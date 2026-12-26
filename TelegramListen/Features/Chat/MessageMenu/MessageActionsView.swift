import SwiftUI

/// List of actions under the message.
///
/// The row under the finger is highlighted; the highlight follows the finger,
/// and the action runs when it is lifted, as in the system menus.
struct MessageActionsView: View {
    let onSelect: (MessageAction) -> Void

    @State private var highlighted: MessageAction?
    @State private var isSelecting = false

    var body: some View {
        VStack(spacing: 0) {
            ForEach(MessageAction.allCases) { action in
                if action.hasSeparatorAbove {
                    Rectangle()
                        .fill(.black.opacity(0.16))
                        .frame(height: 1)
                        .padding(.horizontal, 18)
                        .frame(height: Theme.Menu.separatorHeight)
                }
                row(action)
            }
        }
        .padding(.vertical, Theme.Menu.verticalPadding)
        .frame(width: Theme.Menu.width)
        .contentShape(Rectangle())
        .gesture(selection)
        .sensoryFeedback(.selection, trigger: highlighted) { _, new in new != nil }
        .menuSurface(RoundedRectangle(cornerRadius: Theme.Menu.radius, style: .continuous))
    }

    private func row(_ action: MessageAction) -> some View {
        HStack(spacing: 0) {
            Image(action.icon)
                .frame(width: 30, height: 30)
                .padding(.leading, 21)
                .padding(.trailing, 9.5)
            Text(action.title)
                .font(.system(size: 17))
                .tracking(-0.43)
            Spacer(minLength: 0)
        }
        .foregroundStyle(action.isDestructive ? Theme.Palette.destructive : Theme.Palette.text)
        .frame(height: Theme.Menu.rowHeight)
        .background {
            Capsule()
                .fill(.black.opacity(0.1))
                .padding(.horizontal, 10)
                .opacity(highlighted == action ? 1 : 0)
                .animation(.easeOut(duration: highlighted == action ? 0.06 : 0.18), value: highlighted)
        }
        .accessibilityElement(children: .ignore)
        .accessibilityLabel(action.title)
        .accessibilityAddTraits(.isButton)
        .accessibilityAction { onSelect(action) }
    }

    private var selection: some Gesture {
        DragGesture(minimumDistance: 0)
            .onChanged { value in
                guard !isSelecting else { return }
                highlighted = action(at: value.location)
            }
            .onEnded { value in
                guard !isSelecting else { return }
                highlighted = action(at: value.location)
                guard let action = highlighted else { return }
                isSelecting = true
                // Keeps the highlight visible after a quick tap.
                Task {
                    try? await Task.sleep(for: .milliseconds(120))
                    onSelect(action)
                }
            }
    }

    private func action(at point: CGPoint) -> MessageAction? {
        guard (0...Theme.Menu.width).contains(point.x) else { return nil }
        var top = Theme.Menu.verticalPadding
        for action in MessageAction.allCases {
            if action.hasSeparatorAbove { top += Theme.Menu.separatorHeight }
            if (top..<top + Theme.Menu.rowHeight).contains(point.y) { return action }
            top += Theme.Menu.rowHeight
        }
        return nil
    }
}
