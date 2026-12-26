/// Animated emoji that can stand inside a message.
enum CustomEmoji: String, CaseIterable {
    case shush, mindBlown, nervousLaugh

    var token: String { ":\(rawValue):" }

    /// Name of the Lottie file (an unpacked .tgs) in Resources.
    var animation: String {
        switch self {
        case .shush: "EmojiShush"
        case .mindBlown: "EmojiMindBlown"
        case .nervousLaugh: "EmojiNervousLaugh"
        }
    }

    var symbol: String {
        switch self {
        case .shush: "🤫"
        case .mindBlown: "🤯"
        case .nervousLaugh: "😅"
        }
    }

    init?(token: some StringProtocol) {
        guard let emoji = Self.allCases.first(where: { $0.token == token }) else { return nil }
        self = emoji
    }
}
