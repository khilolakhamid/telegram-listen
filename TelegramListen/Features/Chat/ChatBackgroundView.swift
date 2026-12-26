import SwiftUI

struct ChatBackgroundView: View {
    var body: some View {
        WallpaperImage()
            .ignoresSafeArea()
            .accessibilityHidden(true)
    }
}

/// Soft edges of the chat: under the header and the composer the messages stay visible,
/// slightly blurred and tinted with the wallpaper.
struct ChatEdgesView: View {
    let isPlayerShown: Bool

    /// The zone under the header reaches lower while the player is open.
    private var shift: CGFloat { isPlayerShown ? Theme.Player.height + Theme.Player.topGap : 0 }

    var body: some View {
        ZStack(alignment: .top) {
            ProgressiveBlurView(strength: 0.08, solidPart: 0.75)
                .frame(height: 118 + shift)

            WallpaperImage()
                .blur(radius: 10, opaque: true)
                .mask {
                    VStack(spacing: 0) {
                        Color.black.opacity(Self.top[0].opacity).frame(height: 72 + shift)
                        fade(Self.top, from: .top, to: .bottom)
                        Spacer(minLength: 0)
                        fade(Self.bottom, from: .bottom, to: .top)
                        Color.black.opacity(Self.bottom[0].opacity).frame(height: 24)
                    }
                }
        }
        .ignoresSafeArea()
        .allowsHitTesting(false)
        .accessibilityHidden(true)
    }

    private typealias Point = (distance: CGFloat, opacity: Double)

    /// Distance from the end of the even part and opacity, measured on a Telegram screenshot.
    private static let top: [Point] = [
        (0, 0.77), (8, 0.74), (16, 0.69), (24, 0.59), (32, 0.45),
        (40, 0.27), (48, 0.15), (56, 0.07), (64, 0.03), (74, 0),
    ]
    private static let bottom: [Point] = [
        (0, 0.75), (10, 0.67), (18, 0.55), (28, 0.37), (36, 0.24),
        (42, 0.14), (48, 0.08), (54, 0.03), (62, 0),
    ]

    private func fade(_ points: [Point], from start: UnitPoint, to end: UnitPoint) -> some View {
        let height = points[points.count - 1].distance
        return LinearGradient(
            stops: points.map { .init(color: .black.opacity($0.opacity), location: $0.distance / height) },
            startPoint: start,
            endPoint: end
        )
        .frame(height: height)
    }
}

private struct WallpaperImage: View {
    var body: some View {
        Color.clear
            .overlay(alignment: .top) {
                Image("ChatWallpaper")
                    .resizable()
                    .scaledToFill()
            }
            .clipped()
    }
}
