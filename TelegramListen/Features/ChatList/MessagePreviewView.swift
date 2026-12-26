import Lottie
import SwiftUI
import UIKit

/// Two lines of the last message with animated emoji inside the text.
struct MessagePreviewView: View {
    /// Words and emoji tokens.
    let words: [String]

    var body: some View {
        TwoLineLayout(spacing: Self.spaceWidth, lineHeight: 20) {
            ForEach(words.indices, id: \.self) { index in
                if let emoji = CustomEmoji(token: words[index]) {
                    LottieView(animation: .named(emoji.animation))
                        .looping()
                        .resizable()
                        .frame(width: 20, height: 20)
                } else {
                    Text(words[index]).fixedSize()
                }
            }
            Text("…").fixedSize()
        }
        .clipped()
    }

    private static let font = UIFont.systemFont(ofSize: 15)
    private static let spaceWidth = (" " as NSString).size(withAttributes: [.font: font]).width - 0.23
}

/// Wraps words into two lines. The last subview is the ellipsis: it closes the text when not everything fits.
private struct TwoLineLayout: Layout {
    let spacing: CGFloat
    let lineHeight: CGFloat

    func sizeThatFits(proposal: ProposedViewSize, subviews: Subviews, cache: inout ()) -> CGSize {
        CGSize(width: proposal.replacingUnspecifiedDimensions().width, height: lineHeight * 2)
    }

    func placeSubviews(in bounds: CGRect, proposal: ProposedViewSize, subviews: Subviews, cache: inout ()) {
        guard let ellipsis = subviews.last else { return }
        let words = subviews.dropLast()
        let ellipsisWidth = ellipsis.sizeThatFits(.unspecified).width
        var x: CGFloat = 0
        var line: CGFloat = 0
        var isFull = false

        for (index, word) in words.enumerated() {
            let width = word.sizeThatFits(.unspecified).width
            if !isFull, line == 0, x > 0, x + width > bounds.width {
                x = 0
                line = 1
            }
            // The second line keeps room for the ellipsis, unless this is the last word.
            let reserve = line == 1 && index < words.count - 1 ? ellipsisWidth : 0
            if !isFull, line == 1, x + width + reserve > bounds.width {
                isFull = true
                place(ellipsis, x: max(0, x - spacing), line: line, in: bounds)
            }
            if isFull {
                hide(word, in: bounds)
            } else {
                place(word, x: x, line: line, in: bounds)
                x += width + spacing
            }
        }
        if !isFull { hide(ellipsis, in: bounds) }
    }

    private func place(_ subview: LayoutSubview, x: CGFloat, line: CGFloat, in bounds: CGRect) {
        subview.place(
            at: CGPoint(x: bounds.minX + x, y: bounds.minY + (line + 0.5) * lineHeight),
            anchor: .leading,
            proposal: .unspecified
        )
    }

    /// Below the visible lines, where the view is clipped.
    private func hide(_ subview: LayoutSubview, in bounds: CGRect) {
        subview.place(at: CGPoint(x: bounds.minX, y: bounds.maxY + lineHeight * 2), proposal: .unspecified)
    }
}
