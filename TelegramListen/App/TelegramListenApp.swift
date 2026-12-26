import SwiftUI

@main
struct TelegramListenApp: App {
    var body: some Scene {
        WindowGroup {
            ChatListView()
                .preferredColorScheme(.light)
        }
    }
}
