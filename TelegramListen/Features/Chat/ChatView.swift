import SwiftUI
import UIKit

/// Chat screen. A tap or a long press on a message opens its menu.
struct ChatView: View {
    let chat: Chat
    let onBack: () -> Void

    private var messages: [ChatMessage] { chat.messages }

    @State private var draft = ""
    @FocusState private var isComposerFocused: Bool

    @State private var speech = SpeechPlayer()
    /// Kept after the end, while the player is disappearing.
    @State private var speechAuthor = ""
    @State private var menu: MenuTarget?
    @State private var isMenuShown = false

    var body: some View {
        ZStack {
            // Shows through the soft edges of the blurred chat.
            Theme.Palette.wallpaperBase.ignoresSafeArea()

            content
                .blur(radius: isMenuShown ? Theme.Menu.blurRadius : 0)
                .saturation(isMenuShown ? 1.35 : 1)
                .allowsHitTesting(menu == nil)
                .accessibilityHidden(menu != nil)

            Color(red: 20 / 255, green: 60 / 255, blue: 20 / 255)
                .opacity(isMenuShown ? 0.16 : 0)
                .ignoresSafeArea()
                .allowsHitTesting(false)

            if let menu {
                MessageMenuOverlay(
                    message: menu.message,
                    position: menu.position,
                    sourceFrame: menu.frame,
                    isShown: isMenuShown,
                    onReaction: { _ in closeMenu() },
                    onAction: { perform($0, on: menu.message) },
                    onDismiss: closeMenu
                )
                .onAppear {
                    // A long message travels far, so it should not bounce.
                    let isLong = menu.frame.height > 300
                    withAnimation(.spring(response: 0.4, dampingFraction: isLong ? 1 : 0.8)) { isMenuShown = true }
                }
            }
        }
        .sensoryFeedback(.impact(weight: .medium), trigger: isMenuShown) { _, isShown in isShown }
        .statusBarHidden(isMenuShown)
        .animation(.spring(response: 0.42, dampingFraction: 0.78), value: speech.isActive)
        .onDisappear { speech.stop() }
    }

    private var content: some View {
        ZStack {
            ChatBackgroundView()

            GeometryReader { geometry in
                let composerBottom = composerBottomPadding(safeArea: geometry.safeAreaInsets.bottom)

                ZStack {
                    ScrollViewReader { scroll in
                        ScrollView {
                            MessageListView(
                                chat: chat,
                                speech: speech,
                                hiddenMessageID: menu?.message.id,
                                onOpenMenu: openMenu
                            )
                            .padding(.top, Theme.Header.topGap + Theme.Header.controlSize + 12)
                            .padding(.bottom, composerBottom + Theme.Composer.height + Theme.Bubble.bottomGap)
                            .frame(maxWidth: .infinity, minHeight: geometry.size.height, alignment: .bottom)
                            .contentShape(Rectangle())
                            .onTapGesture { isComposerFocused = false }
                        }
                        .defaultScrollAnchor(.bottom)
                        .contentMargins(
                            .top,
                            speech.isActive ? Theme.Player.height + Theme.Player.topGap : 0,
                            for: .scrollContent
                        )
                        .scrollIndicators(.hidden)
                        .scrollDismissesKeyboard(.interactively)
                        // Follows the voice paragraph by paragraph.
                        .onChange(of: spokenParagraph) { _, paragraph in
                            guard let paragraph, menu == nil else { return }
                            withAnimation(.easeInOut(duration: 0.5)) {
                                scroll.scrollTo(paragraph, anchor: UnitPoint(x: 0, y: 0.3))
                            }
                        }
                    }

                    if messages.isEmpty { EmptyChatView() }

                    ChatEdgesView(isPlayerShown: speech.isActive)

                    VStack(spacing: 0) {
                        ChatHeaderView(peer: chat.peer, onBack: onBack)
                            .padding(.top, Theme.Header.topGap)
                            .zIndex(1)

                        if speech.isActive {
                            AudioPlayerBar(player: speech, title: speechAuthor)
                                .padding(.horizontal, Theme.Header.sideInset)
                                .padding(.top, Theme.Player.topGap)
                                .transition(
                                    .offset(y: -46)
                                        .combined(with: .scale(scale: 0.92))
                                        .combined(with: .opacity)
                                )
                        }

                        Spacer(minLength: 0)

                        ComposerView(text: $draft, isFocused: $isComposerFocused)
                            .padding(.bottom, composerBottom)
                    }
                }
            }
        }
    }

    private var spokenParagraph: ParagraphID? {
        guard let message = messages.first(where: { $0.id == speech.messageID }) else { return nil }
        var left = max(speech.spokenWords, 1)
        for (index, words) in message.paragraphs.enumerated() {
            left -= words.count
            if left <= 0 { return ParagraphID(message: message.id, index: index) }
        }
        return nil
    }

    private func openMenu(for message: ChatMessage, position: GroupPosition, frame: CGRect) {
        guard menu == nil else { return }
        // With the keyboard open, the first tap only hides it.
        guard !isComposerFocused else {
            isComposerFocused = false
            return
        }
        menu = MenuTarget(message: message, position: position, frame: frame)
    }

    private func closeMenu() {
        withAnimation(.spring(response: 0.32, dampingFraction: 0.9), completionCriteria: .logicallyComplete) {
            isMenuShown = false
        } completion: {
            menu = nil
        }
    }

    private func perform(_ action: MessageAction, on message: ChatMessage) {
        switch action {
        case .copy: UIPasteboard.general.string = message.plainText
        case .listen:
            speechAuthor = message.isOutgoing ? "You" : (message.sender ?? chat.peer).title
            speech.start(message)
        default: break
        }
        closeMenu()
    }

    private func composerBottomPadding(safeArea: CGFloat) -> CGFloat {
        if isComposerFocused || safeArea == 0 {
            return Theme.Composer.bottomGap
        }
        return -Theme.Composer.homeIndicatorOverlap
    }
}

/// The message whose menu is open.
private struct MenuTarget {
    let message: ChatMessage
    let position: GroupPosition
    let frame: CGRect
}

#Preview {
    ChatView(chat: Chat.samples[0], onBack: {})
        .preferredColorScheme(.light)
}
