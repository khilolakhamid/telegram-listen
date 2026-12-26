import SwiftUI
import UIKit

/// Home screen: search, chat list and tab bar.
struct ChatListView: View {
    @State private var chats = Chat.samples
    @State private var path: [Chat] = []

    var body: some View {
        NavigationStack(path: $path) {
            ZStack {
                Color.white.ignoresSafeArea()

                ScrollView {
                    VStack(spacing: 0) {
                        searchField
                        ForEach(chats) { chat in
                            Button { open(chat) } label: { ChatRowView(chat: chat) }
                                .buttonStyle(ChatRowButtonStyle())
                        }
                    }
                    .padding(.top, Theme.Header.topGap + Theme.Header.controlSize)
                    .padding(.bottom, Theme.ChatList.tabBarHeight + 20)
                }
                .scrollIndicators(.hidden)

                ChatListHeaderView()
                    .padding(.top, Theme.Header.topGap)
                    .padding(.bottom, 16)
                    .background {
                        // The list dissolves under the header.
                        LinearGradient(
                            stops: [.init(color: .white, location: 0.58), .init(color: .white.opacity(0), location: 1)],
                            startPoint: .top, endPoint: .bottom
                        )
                        .ignoresSafeArea()
                        .allowsHitTesting(false)
                    }
                    .frame(maxHeight: .infinity, alignment: .top)

                TabBarView(unreadChats: chats.filter { $0.unreadCount > 0 }.count)
                    .padding(.horizontal, Theme.ChatList.tabBarInset)
                    .padding(.bottom, 20.67)
                    .frame(maxHeight: .infinity, alignment: .bottom)
                    .ignoresSafeArea(edges: .bottom)
            }
            .toolbar(.hidden, for: .navigationBar)
            .navigationDestination(for: Chat.self) { chat in
                ChatView(chat: chat) { path.removeAll() }
                    .toolbar(.hidden, for: .navigationBar)
            }
        }
    }

    private var searchField: some View {
        HStack(spacing: 8) {
            Image("IconSearch")
            Text("Search").font(.system(size: 17)).tracking(-0.43)
        }
        .foregroundStyle(Theme.Palette.secondaryText)
        .frame(maxWidth: .infinity)
        .frame(height: 44)
        .background(Theme.Palette.searchField, in: Capsule())
        .padding(EdgeInsets(top: 10, leading: 16, bottom: 12.7, trailing: 16))
    }

    /// Opening a chat marks it as read.
    private func open(_ chat: Chat) {
        path = [chat]
        if let index = chats.firstIndex(where: { $0.id == chat.id }) {
            chats[index].unreadCount = 0
        }
    }
}

/// Keeps the swipe back from the screen edge while the system navigation bar is hidden.
extension UINavigationController: UIGestureRecognizerDelegate {
    override open func viewDidLoad() {
        super.viewDidLoad()
        interactivePopGestureRecognizer?.delegate = self
    }

    public func gestureRecognizerShouldBegin(_ gestureRecognizer: UIGestureRecognizer) -> Bool {
        viewControllers.count > 1
    }
}

#Preview {
    ChatListView()
        .preferredColorScheme(.light)
}
