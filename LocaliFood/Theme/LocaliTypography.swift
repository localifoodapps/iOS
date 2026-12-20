//
//  LocaliTypography.swift
//  LocaliFood
//
//  Text styles of the app. Same values as Android ui/theme/Type.kt
//  (Material 3 type scale with Noto Serif). Android "sp" maps to iOS points.
//
//  The font files are in Resources/Fonts and are registered in
//  Configurations/Info.plist under "Fonts provided by application" (UIAppFonts).
//

import SwiftUI
import UIKit

/// The five Noto Serif weights bundled with the app (PostScript names).
enum NotoSerif: String, CaseIterable {
    case light = "NotoSerif-Light"
    case regular = "NotoSerif-Regular"
    case medium = "NotoSerif-Medium"
    case semiBold = "NotoSerif-SemiBold"
    case bold = "NotoSerif-Bold"
}

struct LocaliTextStyle {
    let weight: NotoSerif
    let size: CGFloat
    let lineHeight: CGFloat
    let letterSpacing: CGFloat
    /// The system style this one grows with when the user changes the text size (Dynamic Type).
    let relativeTo: Font.TextStyle

    var font: Font {
        .custom(weight.rawValue, size: size, relativeTo: relativeTo)
    }

    /// Extra space between lines so that one line takes `lineHeight` points, as on Android.
    var lineSpacing: CGFloat {
        let uiFont = UIFont(name: weight.rawValue, size: size) ?? .systemFont(ofSize: size)
        return max(0, lineHeight - uiFont.lineHeight)
    }
}

extension LocaliTextStyle {
    static let displayLarge = LocaliTextStyle(weight: .regular, size: 57, lineHeight: 64, letterSpacing: 0, relativeTo: .largeTitle)
    static let displayMedium = LocaliTextStyle(weight: .regular, size: 45, lineHeight: 52, letterSpacing: 0, relativeTo: .largeTitle)
    static let displaySmall = LocaliTextStyle(weight: .regular, size: 36, lineHeight: 44, letterSpacing: 0, relativeTo: .largeTitle)

    static let headlineLarge = LocaliTextStyle(weight: .semiBold, size: 32, lineHeight: 40, letterSpacing: 0, relativeTo: .title)
    static let headlineMedium = LocaliTextStyle(weight: .semiBold, size: 28, lineHeight: 36, letterSpacing: 0, relativeTo: .title)
    static let headlineSmall = LocaliTextStyle(weight: .semiBold, size: 24, lineHeight: 32, letterSpacing: 0, relativeTo: .title2)

    static let titleLarge = LocaliTextStyle(weight: .medium, size: 22, lineHeight: 28, letterSpacing: 0, relativeTo: .title3)
    static let titleMedium = LocaliTextStyle(weight: .medium, size: 16, lineHeight: 24, letterSpacing: 0.15, relativeTo: .headline)
    static let titleSmall = LocaliTextStyle(weight: .medium, size: 14, lineHeight: 20, letterSpacing: 0.1, relativeTo: .subheadline)

    static let bodyLarge = LocaliTextStyle(weight: .regular, size: 16, lineHeight: 24, letterSpacing: 0.5, relativeTo: .body)
    static let bodyMedium = LocaliTextStyle(weight: .regular, size: 14, lineHeight: 20, letterSpacing: 0.25, relativeTo: .callout)
    static let bodySmall = LocaliTextStyle(weight: .regular, size: 12, lineHeight: 16, letterSpacing: 0.4, relativeTo: .footnote)

    static let labelLarge = LocaliTextStyle(weight: .semiBold, size: 14, lineHeight: 20, letterSpacing: 0.1, relativeTo: .subheadline)
    static let labelMedium = LocaliTextStyle(weight: .medium, size: 12, lineHeight: 16, letterSpacing: 0.5, relativeTo: .caption)
    static let labelSmall = LocaliTextStyle(weight: .medium, size: 11, lineHeight: 16, letterSpacing: 0.5, relativeTo: .caption2)
}

extension View {
    /// Applies a Locali text style, for example `Text("Καλώς ήρθατε").localiTextStyle(.headlineLarge)`.
    func localiTextStyle(_ style: LocaliTextStyle) -> some View {
        font(style.font)
            .tracking(style.letterSpacing)
            .lineSpacing(style.lineSpacing)
    }
}
