import SwiftUI

/// "Edit", the title, new story and new message.
struct ChatListHeaderView: View {
    var body: some View {
        ZStack {
            Text("Chats")
                .font(.system(size: 17, weight: .semibold))
                .tracking(-0.43)

            HStack(spacing: 12) {
                Button {} label: {
                    Text("Edit")
                        .font(.system(size: 17))
                        .tracking(-0.43)
                        .frame(width: 55.67, height: Theme.Header.controlSize)
                }
                .buttonStyle(GlassButtonStyle())

                Spacer()

                Button {} label: {
                    Image("IconNewStory")
                        .frame(width: Theme.Header.controlSize, height: Theme.Header.controlSize)
                }
                .buttonStyle(GlassButtonStyle())
                .accessibilityLabel("New story")

                Button {} label: {
                    Image("IconCompose")
                        .foregroundStyle(.white)
                        .frame(width: Theme.Header.controlSize, height: Theme.Header.controlSize)
                        .background(Theme.Palette.accent, in: Circle())
                }
                .buttonStyle(.plain)
                .accessibilityLabel("New message")
            }
            .padding(.horizontal, Theme.Header.sideInset)
        }
        .foregroundStyle(Theme.Palette.text)
    }
}
