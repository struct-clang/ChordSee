import SwiftUI

// MARK: Info sections
struct InfoSection: View {
    let title: String
    let description: String
    
    var body: some View {
        VStack(alignment: .leading, spacing: 8) {
            Text(title)
                .font(.title2)
                .fontWeight(.bold)
            Text(description)
                .font(.body)
        }
        .padding(.vertical, 8)
    }
}

struct WhatIs: View {
    @Environment(\.dismiss) var dismiss
    
    var body: some View {
        VStack {
            ScrollView {
                VStack(alignment: .leading, spacing: 16) {
                    InfoSection(
                        title: "Purpose",
                        description: "ChordSee was created to help beginner musicians master the basics of music more quickly and easily. Specifically, playing chords."
                    )
                    
                    Divider()
                    
                    InfoSection(
                        title: "How to Use",
                        description: "Tap the desired notes to create a chord. The app will visually and tactilely show you whether you've created the chord correctly."
                    )
                }
                .padding()
            }
            
            // Dismiss button
            Button(action: {
                dismiss()
            }) {
                Text("OK")
                    .font(.headline)
                    .frame(maxWidth: .infinity)
                    .padding()
            }
            .buttonStyle(.glassProminent)
            .padding()
        }
    }
}
