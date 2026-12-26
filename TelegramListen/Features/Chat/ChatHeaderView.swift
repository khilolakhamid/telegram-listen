import Lottie
import SwiftUI

/// Back button, name and status pill, avatar.
struct ChatHeaderView: View {
    let peer: ChatPeer
    var onBack: () -> Void = {}
    var onOpenProfile: () -> Void = {}

    var body: some View {
        ZStack {
            HStack {
                Button(action: onBack) {
                    Image("IconBack")
                        .foregroundStyle(Theme.Palette.icon)
                        .frame(width: Theme.Header.controlSize, height: Theme.Header.controlSize)
                }
                .accessibilityLabel("Back")

                Spacer()

                Button(action: onOpenProfile) {
                    AvatarView(peer: peer, size: Theme.Header.avatarSize)
                        .frame(width: Theme.Header.controlSize, height: Theme.Header.controlSize)
                }
                .accessibilityLabel("\(peer.title) profile")
            }
            .padding(.horizontal, Theme.Header.sideInset)

            Button(action: onOpenProfile) {
                titleLabel
                    .frame(maxWidth: .infinity)
                    .frame(height: Theme.Header.controlSize)
            }
            .padding(.horizontal, Theme.Header.titleInset)
        }
        .buttonStyle(GlassButtonStyle())
    }

    private var titleLabel: some View {
        VStack(spacing: -2.3) {
            HStack(spacing: 5) {
                Text(peer.title)
                    .font(.system(size: 17, weight: .semibold))
                    .tracking(-0.4)
                    .foregroundStyle(Theme.Palette.text)

                if let statusIcon = peer.statusIcon {
                    Image(statusIcon).resizable().scaledToFit().frame(width: 16, height: 16).accessibilityHidden(true)
                }
                if let emojiStatus = peer.emojiStatus {
                    // The line keeps its height; the sticker has empty space above and below.
                    LottieView(animation: .named(emojiStatus))
                        .looping()
                        .resizable()
                        .frame(width: 24, height: 24)
                        .accessibilityHidden(true)
                }
            }
            .frame(height: 21)

            if !peer.status.isEmpty {
                Text(peer.status)
                    .font(.system(size: 12))
                    .foregroundStyle(peer.isActive ? Theme.Palette.accent : .black.opacity(0.5))
                    .frame(height: 16)
            }
        }
        .padding(.top, peer.status.isEmpty ? 0 : 3.3)
        .lineLimit(1)
    }
}
