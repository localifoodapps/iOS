//
//  LocaliShape.swift
//  LocaliFood
//
//  Corner shapes of the app. Same values as Android ui/theme/Shape.kt.
//

import SwiftUI

enum LocaliShape {
    /// 4 pt corners (Android shapes.small). Used by buttons.
    static let small = RoundedRectangle(cornerRadius: 4)
    /// 8 pt corners (Android shapes.medium).
    static let medium = RoundedRectangle(cornerRadius: 8)
    /// 16 pt corners (Android shapes.large).
    static let large = RoundedRectangle(cornerRadius: 16)
    /// Rounded top corners only, for bottom sheets (Android DialogShape).
    static let dialog = UnevenRoundedRectangle(topLeadingRadius: 8, topTrailingRadius: 8)
}
