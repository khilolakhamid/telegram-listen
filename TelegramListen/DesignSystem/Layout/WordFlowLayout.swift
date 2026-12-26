import SwiftUI

/// Places words one after another and wraps them like a paragraph,
/// so that a view, such as an animated emoji, can stand inside the text.
struct WordFlowLayout: Layout {
    let spacing: CGFloat
    let lineHeight: CGFloat

    func sizeThatFits(proposal: ProposedViewSize, subviews: Subviews, cache: inout ()) -> CGSize {
        arrange(subviews, maxWidth: proposal.width ?? .infinity).size
    }

    func placeSubviews(in bounds: CGRect, proposal: ProposedViewSize, subviews: Subviews, cache: inout ()) {
        let points = arrange(subviews, maxWidth: bounds.width).centers
        for (subview, point) in zip(subviews, points) {
            subview.place(
                at: CGPoint(x: bounds.minX + point.x, y: bounds.minY + point.y),
                anchor: .center,
                proposal: .unspecified
            )
        }
    }

    private func arrange(_ subviews: Subviews, maxWidth: CGFloat) -> (size: CGSize, centers: [CGPoint]) {
        var centers: [CGPoint] = []
        var x: CGFloat = 0
        var line: CGFloat = 0
        var width: CGFloat = 0

        for subview in subviews {
            let itemWidth = subview.sizeThatFits(.unspecified).width
            // Half a point of tolerance keeps the wrapping stable after rounding.
            if x > 0, x + itemWidth > maxWidth + 0.5 {
                x = 0
                line += 1
            }
            centers.append(CGPoint(x: x + itemWidth / 2, y: (line + 0.5) * lineHeight))
            width = max(width, x + itemWidth)
            x += itemWidth + spacing
        }
        return (CGSize(width: width, height: (line + 1) * lineHeight), centers)
    }
}
