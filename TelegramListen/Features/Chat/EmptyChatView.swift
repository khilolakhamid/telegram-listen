import Lottie
import SwiftUI

/// Greeting in a chat without messages.
struct EmptyChatView: View {
    var body: some View {
        VStack(spacing: 4) {
            Text("No messages here yet…").fontWeight(.semibold)
            Text("Send a message or tap the greeting below.")
            LottieView(animation: .named("EmojiHey"))
                .looping()
                .resizable()
                .frame(width: 112, height: 112)
                .padding(.top, 8)
                .accessibilityHidden(true)
        }
        .font(.system(size: 15))
        .multilineTextAlignment(.center)
        .foregroundStyle(.white)
        .padding(EdgeInsets(top: 14, leading: 16, bottom: 16, trailing: 16))
        .frame(width: 220)
        .background(Theme.Palette.greeting, in: RoundedRectangle(cornerRadius: 20))
        .allowsHitTesting(false)
    }
}
