import AVFoundation

/// Reading speeds, switched by the button in the player.
enum SpeechSpeed: Double, CaseIterable {
    case normal = 1, faster = 1.5, double = 2

    var label: String {
        switch self {
        case .normal: "1X"
        case .faster: "1.5X"
        case .double: "2X"
        }
    }

    var next: SpeechSpeed {
        switch self {
        case .normal: .faster
        case .faster: .double
        case .double: .normal
        }
    }

    /// Above the default 0.5 the system rate grows about three times faster than the real pace.
    var utteranceRate: Float {
        AVSpeechUtteranceDefaultSpeechRate + Float(rawValue - 1) / 6
    }
}
