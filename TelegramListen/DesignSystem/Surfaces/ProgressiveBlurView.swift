import SwiftUI
import UIKit

/// Light blur of everything below, from full strength at the top to nothing at the bottom.
/// System materials blur much more, so the effect is stopped part of the way.
struct ProgressiveBlurView: UIViewRepresentable {
    /// 0...1, part of the full system blur.
    var strength: CGFloat
    /// Part of the height with an even blur; below it the blur fades out.
    var solidPart: CGFloat

    func makeUIView(context: Context) -> BlurView { BlurView(strength: strength) }

    func updateUIView(_ view: BlurView, context: Context) { view.solidPart = solidPart }

    final class BlurView: UIVisualEffectView {
        private let strength: CGFloat
        private let gradient = GradientMask()
        private var animator: UIViewPropertyAnimator?

        var solidPart: CGFloat = 0.6 {
            didSet { gradient.solidPart = solidPart }
        }

        init(strength: CGFloat) {
            self.strength = strength
            super.init(effect: nil)
            isUserInteractionEnabled = false
            mask = gradient
            // The paused animation is dropped in the background.
            NotificationCenter.default.addObserver(
                self, selector: #selector(applyBlur), name: UIApplication.willEnterForegroundNotification, object: nil
            )
        }

        @available(*, unavailable)
        required init?(coder: NSCoder) { fatalError("init(coder:) is not supported") }

        override func didMoveToWindow() {
            super.didMoveToWindow()
            if window == nil { stop() } else { applyBlur() }
        }

        override func layoutSubviews() {
            super.layoutSubviews()
            gradient.frame = bounds
        }

        @objc private func applyBlur() {
            stop()
            effect = nil
            let animator = UIViewPropertyAnimator(duration: 1, curve: .linear) { [weak self] in
                self?.effect = UIBlurEffect(style: .light)
            }
            animator.pausesOnCompletion = true
            animator.fractionComplete = strength
            self.animator = animator
        }

        private func stop() {
            animator?.stopAnimation(true)
            animator = nil
        }
    }

    private final class GradientMask: UIView {
        override class var layerClass: AnyClass { CAGradientLayer.self }

        var solidPart: CGFloat = 0.6 {
            didSet {
                guard let layer = layer as? CAGradientLayer else { return }
                layer.colors = [UIColor.black.cgColor, UIColor.black.cgColor, UIColor.clear.cgColor]
                layer.locations = [0, NSNumber(value: Double(solidPart)), 1]
            }
        }
    }
}
