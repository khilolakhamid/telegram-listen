import SwiftUI

extension View {
    /// Liquid Glass on iOS 26; a blurred translucent capsule on earlier versions.
    @ViewBuilder
    func glassSurface(interactive: Bool = true) -> some View {
        #if compiler(>=6.2)
        if #available(iOS 26.0, *) {
            glassEffect(
                .regular.tint(.white.opacity(0.45)).interactive(interactive),
                in: Capsule()
            )
        } else {
            background(GlassFallback())
        }
        #else
        background(GlassFallback())
        #endif
    }
}

private struct GlassFallback: View {
    var body: some View {
        Capsule()
            .fill(.ultraThinMaterial)
            .overlay(Capsule().fill(.white.opacity(0.3)))
            .overlay(Capsule().strokeBorder(.white.opacity(0.55), lineWidth: 0.75))
            .overlay(Capsule().stroke(Theme.Palette.glassEdge, lineWidth: 0.5))
            .shadow(color: .black.opacity(0.12), radius: 20, y: 8)
    }
}

/// Shrinks a glass button slightly while it is pressed.
struct GlassButtonStyle: ButtonStyle {
    func makeBody(configuration: Configuration) -> some View {
        configuration.label
            .contentShape(Capsule())
            .glassSurface()
            .scaleEffect(configuration.isPressed ? 0.94 : 1)
            .animation(.easeOut(duration: 0.16), value: configuration.isPressed)
    }
}
