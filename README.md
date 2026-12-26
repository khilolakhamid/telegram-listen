# telegram-listen

A SwiftUI prototype of a **Listen** feature for Telegram on iPhone: any message can be read aloud, and its words light
up as they are spoken.

> **This is a concept, not the official Telegram app.** It is not affiliated with or endorsed by Telegram.

## The feature

Press a message → **Listen**. A player appears under the header with pause, 1X / 1.5X / 2X speed and close.
The text turns pale, and every word and emoji gets its color back as the voice reaches it.

## Run

Open `TelegramListen.xcodeproj` in Xcode 16 or newer and run it on iOS 17 or newer.
On iOS 26 the controls use Liquid Glass. The only dependency, [Lottie](https://github.com/airbnb/lottie-spm), is
downloaded automatically.

The project has not been built in Xcode yet, so the first build may need small fixes.

## Structure

```
TelegramListen/
├── App/            entry point
├── Features/
│   ├── ChatList/   list of chats, tab bar
│   └── Chat/       chat, messages, message menu, player
├── Services/       SpeechPlayer: voice, speed, spoken words
├── Models/         chats, messages, emoji
├── SampleData/     characters and their conversations
├── DesignSystem/   theme, glass, blur, layout
└── Resources/      images, voices, Telegram materials
```

## Assets

Telegram’s icons, wallpaper and animated stickers belong to Telegram and are used only for demonstration.
They are kept in `Resources/Telegram` and in the `Telegram` folder of `Assets.xcassets`.
The voices are synthetic and were recorded with [Kokoro](https://github.com/hexgrad/kokoro).
