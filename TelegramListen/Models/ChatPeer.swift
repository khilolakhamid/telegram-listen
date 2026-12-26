import SwiftUI

/// A person or a group on the other side of the chat.
struct ChatPeer: Identifiable, Hashable {
    let id: String
    let title: String
    /// Empty in Saved Messages.
    var status = ""
    /// Image name in Assets.xcassets; without it the initial is shown on a gradient.
    var avatar: String?
    /// Color of the name in groups and of the gradient under the initial.
    var color = Color.orange
    /// Name of the Lottie file (an unpacked .tgs) in Resources.
    var emojiStatus: String?
    /// A still status instead of the animated one, an image in Assets.xcassets.
    var statusIcon: String?

    /// The status is highlighted.
    var isActive: Bool { status == "online" || status == "typing…" }
}
