import SwiftUI

/// Glass tab bar with the "Chats" tab selected.
struct TabBarView: View {
    let unreadChats: Int

    var body: some View {
        HStack(spacing: 0) {
            tab("Contacts") { Image("TabContacts") }
            tab("Calls") { Image("TabCalls") }
            tab("Chats", isSelected: true) {
                Image("TabChats").overlay(alignment: .topTrailing) {
                    if unreadChats > 0 {
                        Text("\(unreadChats)")
                            .font(.system(size: 13))
                            .foregroundStyle(.white)
                            .padding(.horizontal, 5)
                            .frame(minWidth: 18, minHeight: 18)
                            .background(Theme.Palette.badge, in: Capsule())
                            .offset(x: 9, y: -5)
                    }
                }
            }
            tab("Settings") {
                Text("X")
                    .font(.system(size: 11, weight: .semibold, design: .rounded))
                    .foregroundStyle(.white)
                    .frame(width: 25.3, height: 25.3)
                    .background(
                        LinearGradient(
                            colors: [
                                Color(red: 116 / 255, green: 247 / 255, blue: 250 / 255),
                                Color(red: 111 / 255, green: 202 / 255, blue: 204 / 255),
                            ],
                            startPoint: .top, endPoint: .bottom
                        ),
                        in: Circle()
                    )
            }
        }
        .padding(.horizontal, 8.9)
        .frame(height: Theme.ChatList.tabBarHeight)
        .glassSurface(interactive: false)
    }

    private func tab(_ title: String, isSelected: Bool = false, @ViewBuilder icon: () -> some View) -> some View {
        VStack(spacing: 2.5) {
            icon().frame(height: 27)
            Text(title).font(.system(size: 10, weight: .medium)).frame(height: 12)
        }
        .foregroundStyle(isSelected ? Theme.Palette.accent : Color(white: 0.1))
        .frame(width: 92.67, height: 53.33)
        .background(isSelected ? Color(white: 0.925) : .clear, in: Capsule())
        .frame(maxWidth: .infinity)
        .accessibilityElement(children: .combine)
        .accessibilityAddTraits(isSelected ? [.isButton, .isSelected] : .isButton)
    }
}
