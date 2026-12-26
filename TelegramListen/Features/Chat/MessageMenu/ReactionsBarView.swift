import SwiftUI

/// Row of quick reactions drawn as a thought bubble pointing at the message.
struct ReactionsBarView: View {
    /// Distance of the pointer from the leading edge, or from the trailing one when mirrored.
    let pointerX: CGFloat
    var isMirrored = false
    let isShown: Bool
    /// The bar lies on top of a long message and needs a denser background.
    let overlapsMessage: Bool
    let onSelect: (String) -> Void
    let onExpand: () -> Void

    private let emojis = ["😱", "❤️", "👍", "👎", "🔥", "🥰", "👏"]

    var body: some View {
        HStack(spacing: 0) {
            ForEach(Array(emojis.enumerated()), id: \.element) { index, emoji in
                Button { onSelect(emoji) } label: {
                    Text(emoji)
                        .font(.system(size: 27))
                        .fixedSize()
                        .frame(maxWidth: .infinity, maxHeight: .infinity)
                        .contentShape(Rectangle())
                }
                .scaleEffect(isShown ? 1 : 0.3)
                .animation(.spring(response: 0.35, dampingFraction: 0.6).delay(isShown ? Double(index) * 0.025 : 0), value: isShown)
            }

            Button(action: onExpand) {
                Image(systemName: "chevron.down")
                    .font(.system(size: 14, weight: .bold))
                    .foregroundStyle(.white)
                    .offset(y: 1)
                    .frame(width: 30, height: 30)
                    .background(Color(red: 70 / 255, green: 140 / 255, blue: 50 / 255).opacity(0.5), in: Circle())
                    .frame(maxWidth: .infinity, maxHeight: .infinity)
                    .contentShape(Rectangle())
            }
            .accessibilityLabel("More reactions")
        }
        .buttonStyle(.plain)
        .padding(.horizontal, 2)
        .frame(height: Theme.Menu.reactionsHeight)
        .menuSurface(ReactionsBarShape(pointerX: pointerX, isMirrored: isMirrored), opacity: overlapsMessage ? 0.97 : 0.76)
    }
}

/// Capsule with a bump and a small detached dot below it.
private struct ReactionsBarShape: Shape {
    let pointerX: CGFloat
    let isMirrored: Bool

    func path(in rect: CGRect) -> Path {
        let radius = rect.height / 2
        let bottom = rect.maxY
        var path = Path()

        path.move(to: CGPoint(x: rect.minX + radius, y: rect.minY))
        path.addLine(to: CGPoint(x: rect.maxX - radius, y: rect.minY))
        path.addArc(
            center: CGPoint(x: rect.maxX - radius, y: rect.midY), radius: radius,
            startAngle: .degrees(-90), endAngle: .degrees(90), clockwise: false
        )
        path.addLine(to: CGPoint(x: pointerX + 11, y: bottom))
        path.addQuadCurve(
            to: CGPoint(x: pointerX + 7.8, y: bottom + 1.9),
            control: CGPoint(x: pointerX + 8.2, y: bottom)
        )
        path.addArc(
            center: CGPoint(x: pointerX, y: bottom + 0.3), radius: 8,
            startAngle: .degrees(11.5), endAngle: .degrees(168.5), clockwise: false
        )
        path.addQuadCurve(
            to: CGPoint(x: pointerX - 11, y: bottom),
            control: CGPoint(x: pointerX - 8.2, y: bottom)
        )
        path.addLine(to: CGPoint(x: rect.minX + radius, y: bottom))
        path.addArc(
            center: CGPoint(x: rect.minX + radius, y: rect.midY), radius: radius,
            startAngle: .degrees(90), endAngle: .degrees(270), clockwise: false
        )
        path.closeSubpath()
        path.addEllipse(in: CGRect(x: pointerX + 4.8, y: bottom + 10.1, width: 8.4, height: 8.4))
        return isMirrored ? path.applying(CGAffineTransform(a: -1, b: 0, c: 0, d: 1, tx: rect.width, ty: 0)) : path
    }
}
