/// Position of a message within a run of messages from the same sender.
enum GroupPosition {
    case single, first, middle, last

    init(index: Int, in messages: [ChatMessage]) {
        let message = messages[index]
        func isSameSender(_ other: ChatMessage) -> Bool {
            other.isOutgoing == message.isOutgoing && other.sender == message.sender
        }
        let continues = index > 0 && isSameSender(messages[index - 1])
        let goesOn = index < messages.count - 1 && isSameSender(messages[index + 1])
        switch (continues, goesOn) {
        case (false, false): self = .single
        case (false, true): self = .first
        case (true, false): self = .last
        case (true, true): self = .middle
        }
    }

    var hasTail: Bool { self == .single || self == .last }
    var joinsPrevious: Bool { self == .middle || self == .last }
}
