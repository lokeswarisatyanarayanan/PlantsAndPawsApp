#!/bin/bash
set -euo pipefail

cd "$(dirname "$0")/.."

SOURCE_LINE_LIMIT=200
TEST_LINE_LIMIT=300
LINE_LENGTH_LIMIT=120

# Approved exceptions, one per line, written as "rule path".
# Rules: shorthand-argument, force-try, force-cast, detached-task,
# dispatch-queue, print, line-length, file-length, bare-number,
# text-in-swift, system-font, raw-colour, raw-corner-radius.
# Add a line only with the owner's approval.
ALLOW_LIST=""

git ls-files -z --cached --others --exclude-standard -- '*.swift' |
    xargs -0 awk \
        -v allow_list="$ALLOW_LIST" \
        -v source_limit="$SOURCE_LINE_LIMIT" \
        -v test_limit="$TEST_LINE_LIMIT" \
        -v length_limit="$LINE_LENGTH_LIMIT" '
function report(rule, file, line, message) {
    if ((rule " " file) in allowed) {
        return
    }
    printf "%s:%d: %s\n", file, line, message
    failures++
}

function check_file_length(file, count,    limit) {
    limit = source_limit
    if (is_test_file(file)) {
        limit = test_limit
    }
    if (count > limit) {
        report("file-length", file, count, "file has " count " lines, the limit is " limit)
    }
}

function is_test_file(file) {
    return file ~ /(^|\/)[A-Za-z]*Tests\//
}

function needs_named_numbers(file) {
    if (file ~ /DesignSystem\/(Components|Styles|Modifiers)\//) {
        return 1
    }
    return file ~ /Sources\/[A-Za-z]*Feature\//
}

function check_numbers(file, row, line,    position, number, before, earlier) {
    gsub(/"[^"]*"/, "\"\"", line)
    position = 1
    while (match(substr(line, position), /[0-9][0-9_]*(\.[0-9]+)?/)) {
        number = substr(line, position + RSTART - 1, RLENGTH)
        before = substr(line, position + RSTART - 2, 1)
        earlier = substr(line, position + RSTART - 3, 1)
        position = position + RSTART - 1 + RLENGTH
        if (before ~ /[A-Za-z0-9_]/) {
            continue
        }
        if (before == "." && earlier ~ /[A-Za-z0-9_)\]\\]/) {
            continue
        }
        if (number != "0" && number != "1") {
            report("bare-number", file, row, "give " number " a name: use a DesignSystem token or a static let")
        }
    }
}

function is_copy_key(text) {
    gsub(/ ?\\\([^)]*\)/, "", text)
    if (text == "") {
        return 1
    }
    return text ~ /^[a-z][A-Za-z0-9]*(\.[A-Za-z0-9]+)+$/
}

function check_text(file, row, line,    position, rest, text, finish) {
    position = 1
    while (match(substr(line, position), text_site)) {
        position = position + RSTART - 1 + RLENGTH
        rest = substr(line, position)
        finish = match(rest, /([^\\]|^)"/)
        if (finish == 0) {
            return
        }
        text = substr(rest, 1, RSTART + RLENGTH - 2)
        position = position + RSTART + RLENGTH - 1
        if (!is_copy_key(text)) {
            report("text-in-swift", file, row, "move \"" text "\" to Localizable.xcstrings and use a clear key")
        }
    }
}

BEGIN {
    views = "Text|Label|Button|Toggle|TextField|SecureField|Section|Picker|Link|Menu|Tab"
    views = views "|ContentUnavailableView|LabeledContent|DisclosureGroup|NavigationLink"
    modifiers = "navigationTitle|accessibilityLabel|accessibilityHint|accessibilityValue|alert"
    modifiers = modifiers "|confirmationDialog|help"
    labels = "title|subtitle|detail|message|prompt|placeholder|label|spokenName|description|text"
    text_site = "((^|[^A-Za-z0-9_])(" views ")\\((verbatim: )?"
    text_site = text_site "|\\.(" modifiers ")\\((Text\\()?(verbatim: )?"
    text_site = text_site "|(^|[^A-Za-z0-9_])(" labels "): "
    text_site = text_site "|String\\(localized: )\""
    entry_count = split(allow_list, entries, "\n")
    for (i = 1; i <= entry_count; i++) {
        allowed[entries[i]] = 1
    }
}

FNR == 1 && previous_file != "" {
    check_file_length(previous_file, previous_count)
}

{
    previous_file = FILENAME
    previous_count = FNR
}

/\$[0-9]/ {
    report("shorthand-argument", FILENAME, FNR, "name the closure parameter instead of $0, $1 or $2")
}

/try!/ {
    report("force-try", FILENAME, FNR, "try! is not allowed")
}

/as!/ {
    report("force-cast", FILENAME, FNR, "as! is not allowed")
}

/Task\.detached/ {
    report("detached-task", FILENAME, FNR, "Task.detached is not allowed")
}

/DispatchQueue/ {
    report("dispatch-queue", FILENAME, FNR, "DispatchQueue is not allowed")
}

/(^|[^A-Za-z0-9_])print\(/ {
    report("print", FILENAME, FNR, "print( is not allowed")
}

/\.system\(size:/ {
    report("system-font", FILENAME, FNR, "use a text style from Typography instead of .system(size:)")
}

/Color\((\.[A-Za-z0-9]+, *)?red:/ {
    report("raw-colour", FILENAME, FNR, "use a Theme colour instead of Color(red:)")
}

/[cC]ornerRadius(\(|: *)[0-9]/ {
    report("raw-corner-radius", FILENAME, FNR, "use a Radius value instead of a raw corner radius")
}

needs_named_numbers(FILENAME) && $0 !~ /^[ \t]*\/\// && $0 !~ /static let/ {
    check_numbers(FILENAME, FNR, $0)
}

!is_test_file(FILENAME) && FILENAME !~ /(^|\/)PreviewWords\.swift$/ && $0 !~ /^[ \t]*\/\// {
    check_text(FILENAME, FNR, $0)
}

length($0) > length_limit {
    report("line-length", FILENAME, FNR, "line has " length($0) " characters, the limit is " length_limit)
}

END {
    if (previous_file != "") {
        check_file_length(previous_file, previous_count)
    }
    if (failures > 0) {
        printf "\n%d style problem(s) found.\n", failures
        exit 1
    }
}
'
