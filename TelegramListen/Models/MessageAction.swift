/// Items of the message context menu.
enum MessageAction: String, CaseIterable, Identifiable {
    case reply, copy, listen, pin, forward, delete, select

    var id: Self { self }

    var title: String { rawValue.capitalized }

    /// Every icon is drawn on the same 30×30 pt canvas, already sized and aligned.
    var icon: String { "Menu" + title }

    var isDestructive: Bool { self == .delete }

    /// "Select" is separated from the rest of the menu.
    var hasSeparatorAbove: Bool { self == .select }
}
