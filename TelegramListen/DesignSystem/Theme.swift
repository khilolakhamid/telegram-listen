import SwiftUI

/// Colors and sizes carried over from the web prototype (1 CSS px = 1 pt, 393×852 screen).
enum Theme {
    enum Palette {
        static let accent = Color(red: 59 / 255, green: 134 / 255, blue: 246 / 255)
        static let icon = Color.black
        static let text = Color.black
        static let placeholder = Color.black.opacity(0.4)
        static let sticker = Color.black.opacity(0.46)
        static let messageTime = Color(red: 122 / 255, green: 129 / 255, blue: 139 / 255)
        static let outgoingBubble = Color(red: 239 / 255, green: 254 / 255, blue: 221 / 255)
        static let outgoingTime = Color(red: 95 / 255, green: 169 / 255, blue: 90 / 255)
        static let secondaryText = Color(red: 142 / 255, green: 142 / 255, blue: 146 / 255)
        static let separator = Color(red: 200 / 255, green: 199 / 255, blue: 203 / 255)
        static let searchField = Color(red: 239 / 255, green: 239 / 255, blue: 239 / 255)
        static let badge = Color(red: 1, green: 59 / 255, blue: 48 / 255)
        static let greeting = Color(red: 108 / 255, green: 148 / 255, blue: 82 / 255).opacity(0.72)
        static let datePill = Color(red: 128 / 255, green: 164 / 255, blue: 92 / 255)
        static let wallpaperBase = Color(red: 146 / 255, green: 183 / 255, blue: 136 / 255)
        static let destructive = Color(red: 235 / 255, green: 77 / 255, blue: 61 / 255)
        static let glassEdge = Color(red: 40 / 255, green: 70 / 255, blue: 40 / 255).opacity(0.18)
    }

    enum Header {
        static let controlSize: CGFloat = 44
        static let avatarSize: CGFloat = 38
        static let sideInset: CGFloat = 16
        static let titleInset: CGFloat = 107
        /// Gap between the status bar and the header.
        static let topGap: CGFloat = 5
    }

    enum Player {
        static let height: CGFloat = 40
        static let topGap: CGFloat = 10.3
        static let secondary = Color.black.opacity(0.52)
    }

    enum Composer {
        static let buttonWidth: CGFloat = 40.5
        static let height: CGFloat = 40
        static let gap: CGFloat = 5.5
        static let sideInset: CGFloat = 25.5
        /// The composer sits slightly inside the home indicator area.
        static let homeIndicatorOverlap: CGFloat = 5.67
        /// Gap above the keyboard, and above the edge on devices with a Home button.
        static let bottomGap: CGFloat = 8
    }

    enum Bubble {
        static let radius: CGFloat = 18
        static let lineHeight: CGFloat = 22.67
        /// Words that have not been spoken yet.
        static let unspokenOpacity = 0.3
        static let groupedRadius: CGFloat = 6
        static let groupGap: CGFloat = 2.33
        /// Gap between messages of different senders.
        static let senderGap: CGFloat = 8
        static let sideInset: CGFloat = 10
        static let maxWidth: CGFloat = 339.67
        /// In groups, where the photo of the author stands next to the bubble.
        static let groupMaxWidth: CGFloat = 300
        static let authorSize: CGFloat = 34
        /// Gap between the last message and the composer.
        static let bottomGap: CGFloat = 14.3
    }

    enum ChatList {
        static let rowHeight: CGFloat = 76
        static let avatarSize: CGFloat = 60
        static let sideInset: CGFloat = 16
        static let textInset: CGFloat = 86.3
        static let tabBarHeight: CGFloat = 62.67
        static let tabBarInset: CGFloat = 20.5
    }

    enum Menu {
        static let blurRadius: CGFloat = 28
        static let gap: CGFloat = 8
        static let bottomInset: CGFloat = 83.3
        static let width: CGFloat = 220
        static let leadingInset: CGFloat = 12
        static let radius: CGFloat = 32
        static let rowHeight: CGFloat = 42
        static let verticalPadding: CGFloat = 10
        static let separatorHeight: CGFloat = 20
        static let height = rowHeight * CGFloat(MessageAction.allCases.count) + separatorHeight + verticalPadding * 2

        static let reactionsInset: CGFloat = 17
        static let reactionsMaxWidth: CGFloat = 356.3
        static let reactionsHeight: CGFloat = 45.7
        /// Distance from the top of the reactions bar to the top of the message.
        static let reactionsOffset: CGFloat = 54
        /// The bar never goes higher than this; a long message continues under it.
        static let reactionsMinTop: CGFloat = 60
    }
}
