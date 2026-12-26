import AVFoundation
import NaturalLanguage
import Observation

/// Plays the recorded voice of a message.
/// A message without a recording is read by the system voice with a higher pitch.
@MainActor
@Observable
final class SpeechPlayer: NSObject {
    private(set) var isActive = false
    private(set) var isPlaying = false
    private(set) var speed = SpeechSpeed.normal
    /// Part of the text already read, 0...1.
    private(set) var progress = 0.0
    /// Message being read.
    private(set) var messageID: ChatMessage.ID?
    /// How many of its words and emoji have already been spoken.
    private(set) var spokenWords = 0

    @ObservationIgnored private var recording: AVAudioPlayer?
    /// Start of every word and emoji in the recording, seconds.
    @ObservationIgnored private var wordStarts: [TimeInterval] = []
    @ObservationIgnored private var words: [String] = []
    @ObservationIgnored private var progressTask: Task<Void, Never>?

    @ObservationIgnored private let synthesizer = AVSpeechSynthesizer()
    @ObservationIgnored private var text: NSString = ""
    @ObservationIgnored private var voice: AVSpeechSynthesisVoice?
    /// Start of the word being read, in the whole text.
    @ObservationIgnored private var position = 0
    /// Start of the current utterance, in the whole text.
    @ObservationIgnored private var utteranceStart = 0
    @ObservationIgnored private var utterance: AVSpeechUtterance?

    override init() {
        super.init()
        synthesizer.delegate = self
    }

    func start(_ message: ChatMessage) {
        silence()
        recording = message.voice
            .flatMap { Bundle.main.url(forResource: $0, withExtension: "mp3") }
            .flatMap { try? AVAudioPlayer(contentsOf: $0) }
        recording?.enableRate = true
        recording?.delegate = self
        wordStarts = message.voice.map(Self.wordStarts) ?? []
        words = message.paragraphs.flatMap { $0 }
        messageID = message.id
        spokenWords = 0
        text = message.spokenText as NSString
        voice = Self.voice(for: message.spokenText)
        progress = 0
        speed = .normal
        isActive = true

        let session = AVAudioSession.sharedInstance()
        try? session.setCategory(.playback, mode: .spokenAudio)
        try? session.setActive(true)

        play(from: 0)
    }

    func togglePlayback() {
        if isPlaying {
            silence()
        } else {
            play(from: position)
        }
    }

    func switchSpeed() {
        speed = speed.next
        if let recording {
            recording.rate = Float(speed.rawValue)
            return
        }
        // The rate of a running utterance cannot change, so reading restarts from the same word.
        if isPlaying { speak(from: position) }
    }

    func stop() {
        guard isActive else { return }
        silence()
        recording = nil
        messageID = nil
        isActive = false
        try? AVAudioSession.sharedInstance().setActive(false, options: .notifyOthersOnDeactivation)
    }

    /// Resumes the recording or reads the text from the given character.
    private func play(from start: Int) {
        guard let recording else { return speak(from: start) }
        recording.rate = Float(speed.rawValue)
        recording.play()
        isPlaying = true
        progressTask = Task {
            while !Task.isCancelled {
                progress = recording.currentTime / max(recording.duration, 0.1)
                let count = wordStarts.prefix { $0 <= recording.currentTime }.count
                if count != spokenWords { spokenWords = count }
                try? await Task.sleep(for: .milliseconds(33))
            }
        }
    }

    private func speak(from start: Int) {
        silence()
        position = start
        utteranceStart = start

        let next = AVSpeechUtterance(string: text.substring(from: start))
        next.voice = voice
        next.rate = speed.utteranceRate
        next.pitchMultiplier = 1.7
        utterance = next
        isPlaying = true
        synthesizer.speak(next)
    }

    private func silence() {
        utterance = nil
        isPlaying = false
        progressTask?.cancel()
        recording?.pause()
        synthesizer.stopSpeaking(at: .immediate)
    }

    private static func wordStarts(of recording: String) -> [TimeInterval] {
        guard let url = Bundle.main.url(forResource: recording, withExtension: "json"),
              let data = try? Data(contentsOf: url) else { return [] }
        return (try? JSONDecoder().decode([TimeInterval].self, from: data)) ?? []
    }

    /// The system voice skips emoji, so they are counted together with the word before them.
    private func wordCount(upTo offset: Int) -> Int {
        var spoken = text.substring(to: offset).split(whereSeparator: \.isWhitespace).count
        var count = 0
        for word in words {
            let isEmoji = CustomEmoji(token: word) != nil
            if !isEmoji, spoken == 0 { break }
            if !isEmoji { spoken -= 1 }
            count += 1
        }
        return count
    }

    private static func voice(for text: String) -> AVSpeechSynthesisVoice? {
        let language = NLLanguageRecognizer.dominantLanguage(for: text)?.rawValue ?? "en"
        return AVSpeechSynthesisVoice(language: language == "en" ? "en-US" : language)
    }

    // MARK: Synthesizer events

    private func didReach(_ range: NSRange, in id: ObjectIdentifier) {
        guard let utterance, ObjectIdentifier(utterance) == id, text.length > 0 else { return }
        position = utteranceStart + range.location
        progress = Double(position + range.length) / Double(text.length)
        spokenWords = wordCount(upTo: position + range.length)
    }

    private func didFinish(_ id: ObjectIdentifier) {
        guard let utterance, ObjectIdentifier(utterance) == id else { return }
        self.utterance = nil
        finish()
    }

    private func finish() {
        progressTask?.cancel()
        isPlaying = false
        position = 0
        progress = 1
        spokenWords = words.count
        Task {
            try? await Task.sleep(for: .milliseconds(450))
            // The user may have started reading again in the meantime.
            if !isPlaying { stop() }
        }
    }
}

extension SpeechPlayer: AVSpeechSynthesizerDelegate {
    nonisolated func speechSynthesizer(
        _ synthesizer: AVSpeechSynthesizer,
        willSpeakRangeOfSpeechString characterRange: NSRange,
        utterance: AVSpeechUtterance
    ) {
        let id = ObjectIdentifier(utterance)
        Task { @MainActor in didReach(characterRange, in: id) }
    }

    nonisolated func speechSynthesizer(_ synthesizer: AVSpeechSynthesizer, didFinish utterance: AVSpeechUtterance) {
        let id = ObjectIdentifier(utterance)
        Task { @MainActor in didFinish(id) }
    }
}

extension SpeechPlayer: AVAudioPlayerDelegate {
    nonisolated func audioPlayerDidFinishPlaying(_ player: AVAudioPlayer, successfully flag: Bool) {
        let id = ObjectIdentifier(player)
        Task { @MainActor in
            guard let recording, ObjectIdentifier(recording) == id else { return }
            finish()
        }
    }
}
