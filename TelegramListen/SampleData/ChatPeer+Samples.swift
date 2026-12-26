import SwiftUI

extension ChatPeer {
    static let utya = ChatPeer(id: "utya", title: "Utya", status: "online", avatar: "AvatarUtya", emojiStatus: "StatusGlasses")
    static let gerald = ChatPeer(id: "gerald", title: "Gerald", status: "online", avatar: "AvatarGerald", color: Color(red: 0.21, green: 0.54, blue: 0.82))
    static let pepe = ChatPeer(id: "pepe", title: "Pepe", status: "last seen 5 minutes ago", avatar: "AvatarPepe", color: Color(red: 0.25, green: 0.62, blue: 0.18), emojiStatus: "StatusPepe")
    static let pond = ChatPeer(id: "pond", title: "Pond Neighbors", status: "6 members, 3 online", avatar: "AvatarPond")
    static let dog = ChatPeer(id: "dog", title: "Dog", status: "last seen recently", avatar: "AvatarDog", emojiStatus: "StatusDog")
    static let sister = ChatPeer(id: "sister", title: "Sister", status: "last seen recently", avatar: "AvatarSister")
    static let savedMessages = ChatPeer(id: "saved", title: "Saved Messages", avatar: "AvatarSaved")

    static let goose = ChatPeer(id: "goose", title: "Goose", status: "last seen recently", avatar: "AvatarGoose", color: Color(red: 0.84, green: 0.47, blue: 0.13), emojiStatus: "StatusGoose")
    static let turtle = ChatPeer(id: "turtle", title: "Turtle", status: "typing…", avatar: "AvatarTurtle", color: Color(red: 0.58, green: 0.36, blue: 0.86), statusIcon: "StatusStar")
}
