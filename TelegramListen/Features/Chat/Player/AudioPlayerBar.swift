import SwiftUI

/// Player under the header: pause, title, speed and close.
struct AudioPlayerBar: View {
    let player: SpeechPlayer
    /// Author of the message.
    let title: String

    /// Button under the finger, used to light up the glass before iOS 26.
    @State private var pressed: UnitPoint?
    @State private var glowCenter = UnitPoint.trailing

    var body: some View {
        ZStack {
            VStack(spacing: -0.2) {
                Text(title)
                    .font(.system(size: 14))
                    .foregroundStyle(Theme.Palette.text)
                    .frame(height: 17)
                Text("Reading Aloud")
                    .font(.system(size: 11))
                    .foregroundStyle(Theme.Player.secondary)
                    .frame(height: 13)
            }
            .offset(y: -0.8)
            .accessibilityElement(children: .combine)

            HStack(spacing: 0) {
                Button(action: player.togglePlayback) {
                    Image(systemName: player.isPlaying ? "pause.fill" : "play.fill")
                        .font(.system(size: 17))
                        .contentTransition(.symbolEffect(.replace))
                        .frame(width: 41, height: Theme.Player.height)
                        .contentShape(Rectangle())
                }
                .buttonStyle(style(at: UnitPoint(x: 0.06, y: 0.5)))
                .accessibilityLabel(player.isPlaying ? "Pause" : "Play")

                Spacer()

                Button(action: player.switchSpeed) {
                    SpeedLabel(speed: player.speed)
                        .frame(width: 36, height: Theme.Player.height)
                        .contentShape(Rectangle())
                }
                .buttonStyle(style(at: UnitPoint(x: 0.84, y: 0.5), dims: true))
                .accessibilityLabel("Speed \(player.speed.label)")

                Button(action: player.stop) {
                    Image(systemName: "xmark")
                        .font(.system(size: 14))
                        .frame(width: 41, height: Theme.Player.height)
                        .contentShape(Rectangle())
                }
                .buttonStyle(style(at: UnitPoint(x: 0.94, y: 0.5)))
                .accessibilityLabel("Stop")
            }
            .foregroundStyle(Theme.Palette.icon)
        }
        .frame(height: Theme.Player.height)
        .background(alignment: .bottomLeading) {
            GeometryReader { geometry in
                Rectangle()
                    .fill(.black)
                    .frame(width: geometry.size.width * player.progress, height: 2)
                    .frame(maxHeight: .infinity, alignment: .bottom)
                    .animation(.linear(duration: 0.3), value: player.progress)
            }
            .background { glow }
            .clipShape(Capsule())
        }
        // On iOS 26 the glass itself glows and stretches under the finger.
        .glassSurface()
        .scaleEffect(x: stretch, y: stretch, anchor: glowCenter.x < 0.5 ? .trailing : .leading)
        .animation(.spring(response: 0.3, dampingFraction: 0.6), value: pressed)
        .sensoryFeedback(.selection, trigger: player.speed)
    }

    private var hasNativeGlow: Bool {
        #if compiler(>=6.2)
        if #available(iOS 26.0, *) { return true }
        #endif
        return false
    }

    private var stretch: CGFloat {
        pressed != nil && !hasNativeGlow ? 1.0075 : 1
    }

    private var glow: some View {
        RadialGradient(
            colors: [
                Color(red: 1, green: 0.996, blue: 0.925).opacity(0.95),
                Color(red: 0.96, green: 1, blue: 0.8).opacity(0.15),
            ],
            center: glowCenter,
            startRadius: 50,
            endRadius: 190
        )
        .opacity(pressed != nil && !hasNativeGlow ? 1 : 0)
        .animation(.easeOut(duration: pressed != nil ? 0.13 : 0.42), value: pressed)
    }

    private func style(at point: UnitPoint, dims: Bool = false) -> PlayerButtonStyle {
        PlayerButtonStyle(dims: dims) { isPressed in
            if isPressed { glowCenter = point }
            pressed = isPressed ? point : nil
        }
    }
}

/// Speed between two dashed lines.
private struct SpeedLabel: View {
    let speed: SpeechSpeed

    var body: some View {
        VStack(spacing: 0) {
            dashes
            Text(speed.label)
                .font(.system(size: 11, weight: .semibold, design: .rounded))
                .fixedSize()
                .frame(height: 16.4)
            dashes
        }
        .foregroundStyle(Theme.Player.secondary)
    }

    private var dashes: some View {
        HStack(spacing: 1.7) {
            Capsule().frame(width: 2.25)
            Capsule().frame(width: 5.3)
            Capsule().frame(width: 8.3)
        }
        .frame(height: 1.4)
    }
}

private struct PlayerButtonStyle: ButtonStyle {
    let dims: Bool
    let onPress: (Bool) -> Void

    func makeBody(configuration: Configuration) -> some View {
        configuration.label
            .opacity(dims && configuration.isPressed ? 0.22 : 1)
            .animation(.easeOut(duration: configuration.isPressed ? 0.09 : 0.26), value: configuration.isPressed)
            .onChange(of: configuration.isPressed) { _, isPressed in onPress(isPressed) }
    }
}
