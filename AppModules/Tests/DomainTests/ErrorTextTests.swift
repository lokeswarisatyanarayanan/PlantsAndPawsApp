//
//  ErrorTextTests.swift
//  DomainTests
//
//  Created by Sindhu on 23/12/26.
//

import Core
import Domain
import Testing

struct ErrorTextTests {
    struct UnknownError: Error {}

    @Test(arguments: [AppError.offline, .unreachable, .storage, .unexpected])
    func everyAppErrorHasText(error: AppError) {
        #expect(!ErrorText.message(for: error).isEmpty)
    }

    @Test func distinctErrorsGetDistinctText() {
        #expect(ErrorText.message(for: AppError.offline) != ErrorText.message(for: AppError.storage))
        #expect(ErrorText.message(for: ItemTitleError.empty) != ErrorText.message(for: AppError.unexpected))
    }

    @Test func tooLongMentionsTheLimit() {
        #expect(ErrorText.message(for: ItemTitleError.tooLong(maximum: 80)).contains("80"))
    }

    @Test func unknownErrorsFallBackToGenericText() {
        #expect(ErrorText.message(for: UnknownError()) == ErrorText.message(for: AppError.unexpected))
    }
}
