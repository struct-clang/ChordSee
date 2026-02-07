import SwiftUI

struct LearnWhy: View {
    let notes = ["C", "C#", "D", "D#", "E", "F", "F#", "G"]
    let highlightedNotes = ["C", "E", "G"]

    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: 12) {
                Text("Why these particular notes?")
                    .font(.title)
                    .fontWeight(.bold)

                Text("Chords are built on three or four notes. You can choose the right notes for the chord you want. Let's look at the C Major chord.")

                HStack {
                    ForEach(notes, id: \.self) { note in
                        Text(note)
                            .padding()
                            .background(highlightedNotes.contains(note) ? Color.accentColor.opacity(0.5) : Color.primary.opacity(0.1))
                            .cornerRadius(12)
                    }
                }
                .padding()
                .background(Color.gray.opacity(0.2))
                .cornerRadius(24)

                Text("See? C major chord is built from three notes: C, E, and G. The interval from C to E is a major third (4 semitones), and from E to G is a minor third (3 semitones). Stacking these gives the chord.")
            }
            .frame(maxWidth: .infinity)
            .padding()
        }
    }
}
