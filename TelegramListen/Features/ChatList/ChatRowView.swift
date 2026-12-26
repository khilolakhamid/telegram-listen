import Lottie
import SwiftUI

/// Avatar, name, time, two lines of the last message and the unread badge.
struct ChatRowView: View {
    let chat: Chat

    var body: some View {
        HStack(alignment: .top, spacing: 10.3) {
            AvatarView(peer: chat.peer, size: Theme.ChatList.avatarSize)

            VStack(spacing: 0) {
                title
                HStack(alignment: .top, spacing: 12) {
                    Group {
                        if let words = chat.previewWordsWithEmoji {
                            MessagePreviewView(words: words)
                                .foregroundStyle(Theme.Palette.secondaryText)
                                .accessibilityElement(children: .ignore)
                                .accessibilityLabel(chat.preview)
                        } else {
                            preview
                        }
                    }
                        .font(.system(size: 15))
                        .tracking(-0.23)
                        .lineLimit(2)
                        .lineSpacing(2)
                        .multilineTextAlignment(.leading)
                        .frame(maxWidth: .infinity, alignment: .leading)

                    if chat.unreadCount > 0 {
                        Text("\(chat.unreadCount)")
                            .font(.system(size: 14))
                            .foregroundStyle(.white)
                            .padding(.horizontal, 6)
                            .frame(minWidth: 20, minHeight: 20)
                            .background(Theme.Palette.accent, in: Capsule())
                            .padding(.top, 11)
                            .accessibilityLabel("\(chat.unreadCount) unread")
                    }
                }
            }
        }
        .padding(.top, 8.3)
        .padding(.horizontal, Theme.ChatList.sideInset)
        .frame(height: Theme.ChatList.rowHeight, alignment: .top)
        .overlay(alignment: .bottom) {
            Rectangle()
                .fill(Theme.Palette.separator)
                .frame(height: 0.33)
                .padding(.leading, Theme.ChatList.textInset)
                .padding(.trailing, Theme.ChatList.sideInset)
        }
        .contentShape(Rectangle())
    }

    /// In groups the first line is the author.
    private var preview: Text {
        let text = Text(chat.preview).foregroundColor(Theme.Palette.secondaryText)
        guard let sender = chat.messages.last?.sender else { return text }
        return Text(sender.title + "\n").foregroundColor(Theme.Palette.text) + text
    }

    private var title: some View {
        HStack(spacing: 4) {
            Text(chat.peer.title)
                .font(.system(size: 16, weight: .semibold))
                .tracking(-0.31)
                .foregroundStyle(Theme.Palette.text)
            if let statusIcon = chat.peer.statusIcon {
                Image(statusIcon).resizable().scaledToFit().frame(width: 15, height: 15).accessibilityHidden(true)
            }
            if let emojiStatus = chat.peer.emojiStatus {
                LottieView(animation: .named(emojiStatus))
                    .looping()
                    .resizable()
                    .frame(width: 23, height: 23)
                    .accessibilityHidden(true)
            }
            Spacer(minLength: 8)
            if chat.showsReadMark {
                Image("IconChecks")
                    .foregroundStyle(Theme.Palette.outgoingTime)
                    .accessibilityLabel("Read")
            }
            Text(chat.listDate)
                .font(.system(size: 14))
                .tracking(-0.15)
                .foregroundStyle(Theme.Palette.secondaryText)
        }
        .lineLimit(1)
        .frame(height: 20)
    }
}

struct ChatRowButtonStyle: ButtonStyle {
    func makeBody(configuration: Configuration) -> some View {
        configuration.label
            .background(configuration.isPressed ? Color(red: 229 / 255, green: 229 / 255, blue: 234 / 255) : .white)
    }
}
