import AVFoundation

//MARK: Functions for audio management
@preconcurrency
@MainActor
final class AudioManager {
    
    static let shared = AudioManager()
    
    private let engine = AVAudioEngine()
    private let mixer = AVAudioMixerNode()
    private var buffers: [String: AVAudioPCMBuffer] = [:]
    
    private let orderedNotes = [
        "C","Cs","D","Ds","E","F","Fs","G","Gs","A","As","B"
    ]
    
    private let fileMap: [String: String] = [
        "C#": "Cs",
        "D#": "Ds",
        "F#": "Fs",
        "G#": "Gs",
        "A#": "As"
    ]
    
    private init() {
        engine.attach(mixer)
        engine.connect(mixer, to: engine.mainMixerNode, format: nil)
        loadBuffers()
        try? engine.start()
    }
    
    private func loadBuffers() {
        for note in orderedNotes {
            guard let url = Bundle.main.url(forResource: note, withExtension: "wav") else { continue }
            if let file = try? AVAudioFile(forReading: url),
               let buffer = AVAudioPCMBuffer(pcmFormat: file.processingFormat, frameCapacity: AVAudioFrameCount(file.length)) {
                try? file.read(into: buffer)
                buffers[note] = buffer
            }
        }
    }
    
    func play(_ note: String) {
        let fileNote = fileMap[note] ?? note
        guard let buffer = buffers[fileNote] else { return }
        
        let playerNode = AVAudioPlayerNode()
        engine.attach(playerNode)
        if let index = orderedNotes.firstIndex(of: fileNote) {
            let pan = Float(index) / Float(orderedNotes.count - 1) * 1.6 - 0.8
            playerNode.pan = pan
        }
        engine.connect(playerNode, to: mixer, format: buffer.format)
        playerNode.scheduleBuffer(buffer, at: nil, options: [])
        playerNode.play()
    }
    
    func playChord(_ notes: [String]) {
        for note in notes {
            play(note)
        }
    }
}
