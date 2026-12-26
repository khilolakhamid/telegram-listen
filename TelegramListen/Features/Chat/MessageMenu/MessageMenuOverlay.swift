import SwiftUI

/// Reactions, the message itself and its actions over the blurred chat.
struct MessageMenuOverlay: View {
    let message: ChatMessage
    let position: GroupPosition
    /// Where the message sits in the chat, in screen coordinates.
    let sourceFrame: CGRect
    let isShown: Bool
    let onReaction: (String) -> Void
    let onAction: (MessageAction) -> Void
    let onDismiss: () -> Void

    var body: some View {
        GeometryReader { geometry in
            let top = isShown ? targetTop(screenHeight: geometry.size.height) : sourceFrame.minY
            let barTop = max(top - Theme.Menu.reactionsOffset, Theme.Menu.reactionsMinTop)
            let barWidth = min(Theme.Menu.reactionsMaxWidth, geometry.size.width - Theme.Menu.reactionsInset * 2)
            // Everything about an outgoing message is mirrored.
            let isOutgoing = message.isOutgoing
            let width = geometry.size.width
            let barX = isOutgoing ? width - Theme.Menu.reactionsInset - barWidth : Theme.Menu.reactionsInset
            let menuX = isOutgoing ? width - Theme.Menu.leadingInset - Theme.Menu.width : sourceFrame.minX + 2
            /// Distance of the pointer from the edge of the bar on the sender’s side.
            let reach = (isOutgoing ? width - sourceFrame.minX : sourceFrame.maxX) + 2 - Theme.Menu.reactionsInset
            let pointerX = min(max(reach, 40), barWidth - (isOutgoing ? 34 : 50))

            ZStack(alignment: .topLeading) {
                Color.black.opacity(0.001)
                    .onTapGesture(perform: onDismiss)
                    .accessibilityLabel("Close menu")
                    .accessibilityAddTraits(.isButton)

                MessageBubbleView(message: message, position: position)
                    .frame(width: sourceFrame.width, height: sourceFrame.height)
                    .offset(x: sourceFrame.minX, y: top)
                    .allowsHitTesting(false)

                ReactionsBarView(
                    pointerX: pointerX,
                    isMirrored: isOutgoing,
                    isShown: isShown,
                    overlapsMessage: barTop > top - Theme.Menu.reactionsOffset,
                    onSelect: onReaction,
                    onExpand: onDismiss
                )
                .frame(width: barWidth)
                .scaleEffect(isShown ? 1 : 0.2, anchor: UnitPoint(x: (isOutgoing ? barWidth - pointerX : pointerX) / barWidth, y: 1.2))
                .opacity(isShown ? 1 : 0)
                .offset(x: barX, y: barTop)

                MessageActionsView(onSelect: onAction)
                    .scaleEffect(isShown ? 1 : 0.2, anchor: isOutgoing ? .topTrailing : .topLeading)
                    .opacity(isShown ? 1 : 0)
                    .offset(x: menuX, y: top + sourceFrame.height + Theme.Menu.gap)
            }
        }
        .ignoresSafeArea()
        .accessibilityAddTraits(.isModal)
    }

    /// Lifts the message just enough for the actions to fit under it.
    /// The top of a long message goes beyond the screen.
    private func targetTop(screenHeight: CGFloat) -> CGFloat {
        let highest = screenHeight - Theme.Menu.bottomInset - Theme.Menu.height
            - Theme.Menu.gap - sourceFrame.height
        return min(sourceFrame.minY, highest)
    }
}
