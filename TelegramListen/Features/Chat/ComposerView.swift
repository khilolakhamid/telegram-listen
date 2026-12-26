import SwiftUI

/// Attach button, message field with a sticker button, microphone.
struct ComposerView: View {
    @Binding var text: String
    var isFocused: FocusState<Bool>.Binding
    var onAttach: () -> Void = {}
    var onStickers: () -> Void = {}
    var onRecord: () -> Void = {}

    var body: some View {
        HStack(spacing: Theme.Composer.gap) {
            iconButton("IconAttach", label: "Attach", action: onAttach)
            field
            iconButton("IconMic", label: "Record voice message", action: onRecord)
        }
        .padding(.horizontal, Theme.Composer.sideInset)
    }

    private var field: some View {
        HStack(spacing: 8) {
            TextField(
                "Message",
                text: $text,
                prompt: Text("Message").foregroundStyle(Theme.Palette.placeholder)
            )
            .font(.system(size: 17))
            .tracking(-0.43)
            .foregroundStyle(Theme.Palette.text)
            .tint(Theme.Palette.accent)
            .focused(isFocused)
            .frame(maxHeight: .infinity)

            Button(action: onStickers) {
                Image("IconSticker")
                    .resizable()
                    .frame(width: 19.7, height: 19.7)
                    .foregroundStyle(Theme.Palette.sticker)
                    .contentShape(Rectangle().inset(by: -10))
            }
            .buttonStyle(.plain)
            .accessibilityLabel("Stickers")
        }
        .padding(.leading, 13.5)
        .padding(.trailing, 10.3)
        .frame(height: Theme.Composer.height)
        .glassSurface(interactive: false)
    }

    private func iconButton(_ icon: String, label: String, action: @escaping () -> Void) -> some View {
        Button(action: action) {
            Image(icon)
                .foregroundStyle(Theme.Palette.icon)
                .frame(width: Theme.Composer.buttonWidth, height: Theme.Composer.height)
        }
        .buttonStyle(GlassButtonStyle())
        .accessibilityLabel(label)
    }
}
