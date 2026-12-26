import Foundation

/// A conversation in the chat list.
struct Chat: Identifiable, Hashable {
    let peer: ChatPeer
    var messages: [ChatMessage] = []
    /// Label of the date pill in the chat.
    let day: String
    /// Time or date in the chat list.
    let listDate: String
    var unreadCount = 0
    /// Notes to oneself: no read marks in the list.
    var isSavedMessages = false

    var id: String { peer.id }

    /// Service line of a chat without messages.
    var joinedText: String { "\(peer.title) joined Telegram" }

    var preview: String {
        messages.last?.plainText.replacingOccurrences(of: "\n\n", with: " ") ?? joinedText
    }

    /// The beginning of the last message, if there is an animated emoji in it.
    var previewWordsWithEmoji: [String]? {
        guard let words = messages.last?.paragraphs.joined().prefix(30),
              words.contains(where: { CustomEmoji(token: $0) != nil }) else { return nil }
        return Array(words)
    }

    var showsReadMark: Bool {
        !isSavedMessages && messages.last?.isOutgoing == true
    }
}
