import Lottie
import SwiftUI
import UIKit

/// Message bubble with a tail and the time in the corner; outgoing messages are green, with a read mark.
struct MessageBubbleView: View {
    let message: ChatMessage
    var position = GroupPosition.single
    /// Karaoke: how many words have been spoken; the rest are pale. Without it all the text is solid.
    var spokenWords: Int?

    var body: some View {
        VStack(alignment: .leading, spacing: 0) {
            if let sender = message.sender, !position.joinsPrevious {
                Text(sender.title)
                    .font(.system(size: 14, weight: .semibold))
                    .tracking(-0.15)
                    .foregroundStyle(sender.color)
                    .frame(height: 18)
            }
            content
        }
            .foregroundStyle(Theme.Palette.text)
            .overlay(alignment: .bottomTrailing) {
                HStack(spacing: 3) {
                    Text(message.time).font(.system(size: 12).monospacedDigit())
                    if message.isOutgoing { Image("IconChecks") }
                }
                .foregroundStyle(message.isOutgoing ? Theme.Palette.outgoingTime : Theme.Palette.messageTime)
                .fixedSize()
                .offset(y: 1.1)
            }
            .padding(EdgeInsets(top: 5.4, leading: 10.67, bottom: 5.6, trailing: 11.3))
            .background(alignment: message.isOutgoing ? .bottomTrailing : .bottomLeading) {
                if position.hasTail {
                    Image("BubbleTail")
                        .foregroundStyle(fill)
                        .scaleEffect(x: message.isOutgoing ? -1 : 1)
                        .offset(x: message.isOutgoing ? 5.62 : -5.62)
                }
            }
            .background(fill, in: shape)
            .accessibilityElement(children: .ignore)
            .accessibilityLabel("\(message.plainText), \(message.time)")
    }

    /// Paragraphs without emoji are plain text; those with emoji are laid out word by word.
    private var content: some View {
        let paragraphs = message.paragraphs
        return VStack(alignment: .leading, spacing: Theme.Bubble.lineHeight) {
            ForEach(paragraphs.indices, id: \.self) { index in
                let wordsBefore = paragraphs[..<index].reduce(0) { $0 + $1.count }
                let spoken = spokenWords.map { min(max($0 - wordsBefore, 0), paragraphs[index].count) }
                paragraph(
                    paragraphs[index],
                    spoken: spoken ?? paragraphs[index].count,
                    isLast: index == paragraphs.count - 1
                )
                .id(ParagraphID(message: message.id, index: index))
            }
        }
        .animation(.easeOut(duration: 0.22), value: spokenWords)
    }

    /// The transparent copy of the time reserves room at the end of the last line.
    @ViewBuilder
    private func paragraph(_ words: [String], spoken: Int, isLast: Bool) -> some View {
        if words.contains(where: { CustomEmoji(token: $0) != nil }) {
            WordFlowLayout(spacing: Self.spaceWidth, lineHeight: Theme.Bubble.lineHeight) {
                ForEach(words.indices, id: \.self) { index in
                    Group {
                        if let emoji = CustomEmoji(token: words[index]) {
                            LottieView(animation: .named(emoji.animation))
                                .looping()
                                .resizable()
                                .frame(width: 24, height: 24)
                        } else {
                            styled(words[index]).fixedSize()
                        }
                    }
                    .opacity(index < spoken ? 1 : Theme.Bubble.unspokenOpacity)
                }
                if isLast { timeSpacer.fixedSize() }
            }
        } else {
            let solid = styled(words.prefix(spoken).joined(separator: " "))
            let pale = styled((spoken == 0 ? "" : " ") + words.dropFirst(spoken).joined(separator: " "))
                .foregroundColor(Theme.Palette.text.opacity(Theme.Bubble.unspokenOpacity))
            let text = spoken == words.count ? solid : solid + pale

            (isLast ? text + timeSpacer : text)
                .contentTransition(.opacity)
                .lineSpacing(Theme.Bubble.lineHeight - Self.font.lineHeight)
                .padding(.vertical, (Theme.Bubble.lineHeight - Self.font.lineHeight) / 2)
                .fixedSize(horizontal: false, vertical: true)
        }
    }

    private func styled(_ text: String) -> Text {
        Text(text).font(Font(Self.font as CTFont)).tracking(Self.tracking)
    }

    private var timeSpacer: Text {
        Text("  \(message.time)" + (message.isOutgoing ? "      " : "")).font(.system(size: 12)).foregroundColor(.clear)
    }

    private static let font = UIFont.systemFont(ofSize: 17)
    private static let tracking: CGFloat = -0.43
    private static let spaceWidth = (" " as NSString).size(withAttributes: [.font: font]).width + tracking

    private var fill: Color { message.isOutgoing ? Theme.Palette.outgoingBubble : .white }

    /// Corners between messages of one group are smaller, on the side of the sender.
    private var shape: UnevenRoundedRectangle {
        let radius = Theme.Bubble.radius
        let top = position.joinsPrevious ? Theme.Bubble.groupedRadius : radius
        let bottom = position.hasTail ? radius : Theme.Bubble.groupedRadius
        return UnevenRoundedRectangle(
            topLeadingRadius: message.isOutgoing ? radius : top,
            bottomLeadingRadius: message.isOutgoing ? radius : bottom,
            bottomTrailingRadius: message.isOutgoing ? bottom : radius,
            topTrailingRadius: message.isOutgoing ? top : radius
        )
    }
}

/// Lets the chat scroll to the paragraph being read.
struct ParagraphID: Hashable {
    let message: ChatMessage.ID
    let index: Int
}
