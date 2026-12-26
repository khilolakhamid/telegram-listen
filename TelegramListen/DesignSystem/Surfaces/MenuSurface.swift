import SwiftUI

extension View {
    /// Light glass for menus shown over the already blurred chat.
    func menuSurface<S: Shape>(_ shape: S, opacity: Double = 0.76) -> some View {
        background {
            shape
                .fill(Color(red: 238 / 255, green: 1, blue: 228 / 255).opacity(opacity))
                .overlay(shape.stroke(.white.opacity(0.75), lineWidth: 1))
                .background(shape.stroke(Color(red: 20 / 255, green: 60 / 255, blue: 20 / 255).opacity(0.4), lineWidth: 2))
                .compositingGroup()
                .shadow(color: .black.opacity(0.14), radius: 20, y: 10)
        }
    }
}
