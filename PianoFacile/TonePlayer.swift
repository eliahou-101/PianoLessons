import AVFoundation
import Foundation

final class TonePlayer: ObservableObject {
    private let engine = AVAudioEngine()
    private let player = AVAudioPlayerNode()
    private var isStarted = false

    init() {
        engine.attach(player)
        let format = AVAudioFormat(standardFormatWithSampleRate: 44_100, channels: 1)!
        engine.connect(player, to: engine.mainMixerNode, format: format)
    }

    func play(midi: Int) {
        startIfNeeded()
        let frequency = 440.0 * pow(2.0, Double(midi - 69) / 12.0)
        let sampleRate = 44_100.0
        let duration = 1.1
        let frameCount = AVAudioFrameCount(sampleRate * duration)
        let format = AVAudioFormat(standardFormatWithSampleRate: sampleRate, channels: 1)!
        guard let buffer = AVAudioPCMBuffer(pcmFormat: format, frameCapacity: frameCount),
              let channel = buffer.floatChannelData?[0] else { return }
        buffer.frameLength = frameCount
        for frame in 0..<Int(frameCount) {
            let t = Double(frame) / sampleRate
            let envelope = exp(-3.2 * t)
            let tone = sin(2 * Double.pi * frequency * t)
                + 0.35 * sin(2 * Double.pi * frequency * 2 * t)
                + 0.12 * sin(2 * Double.pi * frequency * 3 * t)
            channel[frame] = Float(0.42 * envelope * tone)
        }
        player.stop()
        player.scheduleBuffer(buffer, at: nil, options: .interrupts)
        player.play()
    }

    private func startIfNeeded() {
        guard !isStarted else { return }
        try? AVAudioSession.sharedInstance().setCategory(.playback, mode: .default)
        try? AVAudioSession.sharedInstance().setActive(true)
        try? engine.start()
        isStarted = true
    }
}
