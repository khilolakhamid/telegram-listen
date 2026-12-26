import SwiftUI

/// Date pill and messages. A tap or a long press on a message opens its menu.
struct MessageListView: View {
    let chat: Chat
    let speech: SpeechPlayer
    /// Hidden here while the menu shows its own copy.
    let hiddenMessageID: ChatMessage.ID?
    /// Passes the message, its position in the group and its frame on the screen.
    let onOpenMenu: (ChatMessage, GroupPosition, CGRect) -> Void

    var body: some View {
        VStack(spacing: Theme.Bubble.groupGap) {
            servicePill(chat.day)
            if chat.messages.isEmpty { servicePill(chat.joinedText) }

            ForEach(Array(chat.messages.enumerated()), id: \.element.id) { index, message in
                let position = GroupPosition(index: index, in: chat.messages)
                HStack(alignment: .bottom, spacing: 6) {
                    if let sender = message.sender {
                        AvatarView(peer: sender, size: Theme.Bubble.authorSize)
                            .opacity(position.hasTail ? 1 : 0)
                    }
                    MessageRow(message: message, position: position, speech: speech) { frame in
                        onOpenMenu(message, position, frame)
                    }
                    .opacity(message.id == hiddenMessageID ? 0 : 1)
                }
                .frame(maxWidth: .infinity, alignment: message.isOutgoing ? .trailing : .leading)
                .padding(.top, index > 0 && !position.joinsPrevious ? Theme.Bubble.senderGap - Theme.Bubble.groupGap : 0)
            }
        }
        .padding(.horizontal, Theme.Bubble.sideInset)
    }

    private func servicePill(_ text: String) -> some View {
        Text(text)
            .font(.system(size: 12.5, weight: .medium))
            .foregroundStyle(.white)
            .padding(.horizontal, 7.2)
            .frame(height: 21.67)
            .background(Theme.Palette.datePill, in: RoundedRectangle(cornerRadius: 10))
            .padding(.bottom, 7.3)
    }
}

private struct MessageRow: View {
    let message: ChatMessage
    let position: GroupPosition
    let speech: SpeechPlayer
    let onOpenMenu: (CGRect) -> Void

    @State private var isPressed = false
    /// A plain reference, so that scrolling does not redraw the row.
    @State private var frame = FrameBox()

    /// Only the row of the playing message is redrawn on every word.
    private var spokenWords: Int? {
        speech.messageID == message.id ? speech.spokenWords : nil
    }

    var body: some View {
        MessageBubbleView(message: message, position: position, spokenWords: spokenWords)
            .background {
                GeometryReader { geometry in
                    Color.clear.onChange(of: geometry.frame(in: .global), initial: true) { _, newFrame in
                        frame.value = newFrame
                    }
                }
            }
            .frame(maxWidth: message.sender == nil ? Theme.Bubble.maxWidth : Theme.Bubble.groupMaxWidth, alignment: message.isOutgoing ? .trailing : .leading)
            .fixedSize(horizontal: false, vertical: true)
            .opacity(isPressed ? 0.85 : 1)
            .animation(.easeOut(duration: 0.2), value: isPressed)
            .onTapGesture { onOpenMenu(frame.value) }
            .onLongPressGesture(minimumDuration: 0.25) {
                onOpenMenu(frame.value)
            } onPressingChanged: {
                isPressed = $0
            }
            .accessibilityAddTraits(.isButton)
            .accessibilityHint("Opens the message menu")
    }
}

private final class FrameBox {
    var value = CGRect.zero
}
