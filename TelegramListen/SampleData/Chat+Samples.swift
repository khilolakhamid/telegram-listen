extension Chat {
    static let samples = [
        Chat(
            peer: .utya,
            messages: ChatMessage.utya,
            day: "Today",
            listDate: "09:41",
            unreadCount: 1
        ),
        Chat(
            peer: .pepe,
            messages: ChatMessage.pepe,
            day: "Today",
            listDate: "09:24"
        ),
        Chat(peer: .pond, messages: ChatMessage.pond, day: "Today", listDate: "09:05"),
        Chat(peer: .gerald, messages: ChatMessage.gerald, day: "Today", listDate: "09:01"),
        Chat(peer: .goose, messages: ChatMessage.goose, day: "Today", listDate: "08:55"),
        Chat(peer: .turtle, messages: ChatMessage.turtle, day: "Today", listDate: "08:40"),
        Chat(
            peer: .dog,
            messages: ChatMessage.dog,
            day: "Yesterday",
            listDate: "Fri"
        ),
        Chat(
            peer: .sister,
            day: "December 24",
            listDate: "Thu"
        ),
        Chat(
            peer: .savedMessages,
            messages: ChatMessage.saved,
            day: "December 23",
            listDate: "Wed",
            isSavedMessages: true
        ),
    ]
}
