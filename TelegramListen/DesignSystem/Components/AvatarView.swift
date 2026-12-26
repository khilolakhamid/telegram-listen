import SwiftUI

/// Round photo, or the initial on a gradient when there is no photo.
struct AvatarView: View {
    let peer: ChatPeer
    let size: CGFloat

    var body: some View {
        Group {
            if let avatar = peer.avatar {
                Image(avatar).resizable().scaledToFill()
            } else {
                Text(peer.title.prefix(1))
                    .font(.system(size: size * 0.42, weight: .semibold, design: .rounded))
                    .foregroundStyle(.white)
                    .frame(width: size, height: size)
                    .background(LinearGradient(colors: [peer.color.opacity(0.7), peer.color], startPoint: .top, endPoint: .bottom))
                    .background(.white)
            }
        }
        .frame(width: size, height: size)
        .clipShape(Circle())
        .accessibilityHidden(true)
    }
}
