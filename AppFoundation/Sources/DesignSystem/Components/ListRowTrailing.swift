//
//  ListRowTrailing.swift
//  DesignSystem
//
//  Created by Sindhu on 23/12/26.
//

import SwiftUI

public enum ListRowTrailing {
    case nothing
    case chevron
    case image(Image)
    case text(String)
    case tag(String, TagKind)
}
