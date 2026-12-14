import SwiftUI

// MARK: - NOOP visual foundation
//
// These tokens describe the visual treatment used by NOOP's existing views. They deliberately
// contain no navigation, state, or domain semantics: screens keep their current hierarchy and data
// bindings, while cards, gauges, typography, and chrome share one maintainable source of truth.

public enum NoopVisualStyle {
    // Native-iOS surfaces: the values of UIKit's grouped system colours (systemGroupedBackground,
    // secondary/tertiarySystemGroupedBackground, opaqueSeparator, label ramp), written as light/dark
    // hex pairs so the same tokens resolve identically on iOS, macOS and the watch.
    public static let canvas = Color(light: "#F2F2F7", dark: "#000000")
    public static let surface = Color(light: "#FFFFFF", dark: "#1C1C1E")
    public static let surfaceTop = Color(light: "#FFFFFF", dark: "#2C2C2E")
    public static let surfaceBottom = Color(light: "#FFFFFF", dark: "#1C1C1E")
    public static let inset = Color(light: "#E5E5EA", dark: "#2C2C2E")

    public static let border = Color(light: "#C6C6C8", dark: "#38383A")
    public static let borderHighlight = Color(light: "#D1D1D6", dark: "#48484A")
    public static let divider = Color(light: "#C6C6C8", dark: "#38383A")

    public static let primaryText = Color(light: "#000000", dark: "#FFFFFF")
    public static let secondaryText = Color(light: "#6C6C70", dark: "#AEAEB2")
    public static let tertiaryText = Color(light: "#8E8E93", dark: "#7C7C80")

    public static let mint = Color(light: "#149A78", dark: "#69DDB8")
    public static let mintDeep = Color(light: "#0D765C", dark: "#13A982")
    public static let mintGlow = Color(light: "#38C99E", dark: "#54E6BD")

    /// iOS system blue (UIColor.systemBlue light/dark) — the native chrome accent.
    public static let systemBlue = Color(light: "#007AFF", dark: "#0A84FF")

    public static let cardRadius: CGFloat = 12
    public static let compactRadius: CGFloat = 10
    public static let pillRadius: CGFloat = 999
    public static let pagePadding: CGFloat = 16
    public static let cardPadding: CGFloat = 16
    public static let itemGap: CGFloat = 12
    public static let sectionGap: CGFloat = 26
}

/// Shared card/panel treatment: a flat grouped-cell surface, like an inset-grouped list section.
/// No gradient, glow, tint wash or drop shadow; macOS adds a hairline so cards separate from the window.
/// `tint` and `elevated` are kept for API compatibility with existing call sites.
public struct NoopPanelSurface: View {
    public var tint: Color?
    public var cornerRadius: CGFloat
    public var elevated: Bool
    public var surfaceOpacity: Double

    public init(
        tint: Color? = nil,
        cornerRadius: CGFloat = NoopVisualStyle.cardRadius,
        elevated: Bool = false,
        surfaceOpacity: Double = 1
    ) {
        self.tint = tint
        self.cornerRadius = cornerRadius
        self.elevated = elevated
        self.surfaceOpacity = surfaceOpacity
    }

    public var body: some View {
        let shape = RoundedRectangle(cornerRadius: min(cornerRadius, NoopVisualStyle.cardRadius), style: .continuous)
        #if os(iOS)
        shape
            .fill(NoopVisualStyle.surface)
            .opacity(surfaceOpacity)
        #else
        shape
            .fill(NoopVisualStyle.surface)
            .overlay(shape.strokeBorder(NoopVisualStyle.border.opacity(0.6), lineWidth: 0.5))
            .opacity(surfaceOpacity)
        #endif
    }
}

/// Shared edge-to-edge chrome for sheet and split-view headers. Unlike a card it has no
/// rounded outline or elevation, but it uses the same top-lit surface ramp and divider token.
public struct NoopChromeSurface: View {
    public init() {}

    public var body: some View {
        NoopVisualStyle.surface
        .overlay(alignment: .bottom) {
            Rectangle()
                .fill(NoopVisualStyle.divider)
                .frame(height: 0.5)
        }
    }
}

public extension View {
    func noopPanel(
        tint: Color? = nil,
        cornerRadius: CGFloat = NoopVisualStyle.cardRadius,
        elevated: Bool = false,
        surfaceOpacity: Double = 1
    ) -> some View {
        background {
            NoopPanelSurface(
                tint: tint,
                cornerRadius: cornerRadius,
                elevated: elevated,
                surfaceOpacity: surfaceOpacity
            )
        }
    }
}
