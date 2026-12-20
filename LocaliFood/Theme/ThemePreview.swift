//
//  ThemePreview.swift
//  LocaliFood
//
//  Preview-only screen that shows the theme: colors, text styles and shapes.
//  Open this file and the Canvas (Editor > Canvas) to see it. It is not shown in the app.
//

import SwiftUI

private struct ColorSwatch: View {
    let name: String
    let color: Color
    let onColor: Color

    var body: some View {
        Text(name)
            .localiTextStyle(.labelMedium)
            .foregroundStyle(onColor)
            .frame(maxWidth: .infinity, minHeight: 44)
            .background(color, in: LocaliShape.medium)
    }
}

private struct ThemePreview: View {
    private let textStyles: [(String, LocaliTextStyle)] = [
        ("displaySmall", .displaySmall),
        ("headlineLarge", .headlineLarge),
        ("headlineSmall", .headlineSmall),
        ("titleLarge", .titleLarge),
        ("titleMedium", .titleMedium),
        ("bodyLarge", .bodyLarge),
        ("bodyMedium", .bodyMedium),
        ("bodySmall", .bodySmall),
        ("labelLarge", .labelLarge),
        ("labelSmall", .labelSmall),
    ]

    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: 16) {
                Text("Καλώς ήρθατε")
                    .localiTextStyle(.headlineLarge)
                    .foregroundStyle(.localiPrimary)

                LazyVGrid(columns: [GridItem(), GridItem()], spacing: 8) {
                    ColorSwatch(name: "Primary", color: .localiPrimary, onColor: .localiOnPrimary)
                    ColorSwatch(name: "PrimaryContainer", color: .localiPrimaryContainer, onColor: .localiOnPrimaryContainer)
                    ColorSwatch(name: "Secondary", color: .localiSecondary, onColor: .localiOnSecondary)
                    ColorSwatch(name: "SecondaryContainer", color: .localiSecondaryContainer, onColor: .localiOnSecondaryContainer)
                    ColorSwatch(name: "Tertiary", color: .localiTertiary, onColor: .localiOnTertiary)
                    ColorSwatch(name: "TertiaryContainer", color: .localiTertiaryContainer, onColor: .localiOnTertiaryContainer)
                    ColorSwatch(name: "Surface", color: .localiSurface, onColor: .localiOnSurface)
                    ColorSwatch(name: "SurfaceVariant", color: .localiSurfaceVariant, onColor: .localiOnSurfaceVariant)
                    ColorSwatch(name: "Error", color: .localiError, onColor: .localiOnError)
                    ColorSwatch(name: "ErrorContainer", color: .localiErrorContainer, onColor: .localiOnErrorContainer)
                }

                ForEach(textStyles, id: \.0) { name, style in
                    Text("\(name): Τοπικά προϊόντα")
                        .localiTextStyle(style)
                        .foregroundStyle(.localiOnBackground)
                }

                HStack(spacing: 8) {
                    LocaliShape.small.stroke(.localiOutline).frame(width: 64, height: 40)
                    LocaliShape.medium.stroke(.localiOutline).frame(width: 64, height: 40)
                    LocaliShape.large.stroke(.localiOutline).frame(width: 64, height: 40)
                    LocaliShape.dialog.fill(.localiSurfaceVariant).frame(width: 64, height: 40)
                }
            }
            .padding(16)
        }
        .background(.localiBackground)
    }
}

#Preview("Light") {
    ThemePreview()
}

#Preview("Dark") {
    ThemePreview()
        .preferredColorScheme(.dark)
}
