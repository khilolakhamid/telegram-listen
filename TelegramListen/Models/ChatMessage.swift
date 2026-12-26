import Foundation

/// A text message.
struct ChatMessage: Identifiable, Hashable {
    let id: String
    /// May contain animated emoji as tokens, such as `:shush:`.
    let text: String
    let time: String
    var isOutgoing = false
    /// Author, in groups.
    var sender: ChatPeer?
    /// Recorded voice for "Listen" in Resources; without it the system voice reads the text.
    var voice: String?

    /// Words and emoji in reading order, by paragraphs.
    var paragraphs: [[String]] {
        text.components(separatedBy: "\n\n").map { $0.components(separatedBy: " ") }
    }

    /// Text for the clipboard and VoiceOver, with regular emoji in place of the animated ones.
    var plainText: String { replacingEmoji { $0.symbol } }

    /// Text to read aloud, without emoji.
    var spokenText: String { replacingEmoji { _ in "" } }

    private func replacingEmoji(with replacement: (CustomEmoji) -> String) -> String {
        CustomEmoji.allCases.reduce(text) { result, emoji in
            result.replacingOccurrences(of: emoji.token, with: replacement(emoji))
        }
    }
}
