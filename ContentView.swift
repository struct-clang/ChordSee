import SwiftUI
import UIKit
import AVFoundation

struct ContentView: View {
    @State private var selectedNotes: [String] = []
    @State private var chordCorrect: Bool? = nil
    @State private var targetChord: [String] = []
    @State private var chordName: String = ""
    
    @State private var previousChord: [String] = []
    @State private var previousName: String = ""
    
    @State private var showNewCard = false
    @State private var newCardScale: CGFloat = 0
    @State private var newCardOpacity: Double = 0
    @State private var oldCardScale: CGFloat = 1
    @State private var oldCardOpacity: Double = 1
    @State private var oldCardBlur: CGFloat = 0
    @State private var newCardBlur: CGFloat = 4
    
    @State private var isShownWhatIs = true
    @State private var isShownLearnWhy = false

    let allChords: [(name: String, notes: [String])] = [
        ("C Major", ["C","E","G"]),
        ("C Minor", ["C","D#","G"]),
        ("C7", ["C","E","G","A#"]),
        ("Cmaj7", ["C","E","G","B"]),
        ("Csus2", ["C","D","G"]),
        ("Csus4", ["C","F","G"]),
        ("C# Major", ["C#","F","G#"]),
        ("C# Minor", ["C#","E","G#"]),
        ("D Major", ["D","F#","A"]),
        ("D Minor", ["D","F","A"]),
        ("D7", ["D","F#","A","C"]),
        ("Dmaj7", ["D","F#","A","C#"]),
        ("Dsus2", ["D","E","A"]),
        ("Dsus4", ["D","G","A"]),
        ("Eb Major", ["D#","G","A#"]),
        ("Eb Minor", ["D#","F#","A#"]),
        ("E Major", ["E","G#","B"]),
        ("E Minor", ["E","G","B"]),
        ("F Major", ["F","A","C"]),
        ("F Minor", ["F","G#","C"]),
        ("F7", ["F","A","C","D#"]),
        ("Fmaj7", ["F","A","C","E"]),
        ("Fsus2", ["F","G","C"]),
        ("Fsus4", ["F","A#","C"]),
        ("F# Major", ["F#","A#","C#"]),
        ("F# Minor", ["F#","A","C#"]),
        ("G Major", ["G","B","D"]),
        ("G Minor", ["G","A#","D"]),
        ("G7", ["G","B","D","F"]),
        ("Gmaj7", ["G","B","D","F#"]),
        ("Gsus2", ["G","A","D"]),
        ("Gsus4", ["G","C","D"]),
        ("A Major", ["A","C#","E"]),
        ("A Minor", ["A","C","E"]),
        ("A7", ["A","C#","E","G"]),
        ("Amaj7", ["A","C#","E","G#"]),
        ("Asus2", ["A","B","E"]),
        ("Asus4", ["A","D","E"]),
        ("B Major", ["B","D#","F#"]),
        ("B Minor", ["B","D","F#"])
    ]

    var body: some View {
        NavigationStack {
            VStack {
                ZStack {
                    VStack {
                        HStack {
                            ForEach(previousChord, id: \.self) { note in
                                Text(note)
                                    .padding()
                                    .padding(.horizontal)
                                    .background(selectedNotes.contains(note) && chordCorrect == true ? Color.green.opacity(0.5) :
                                                chordCorrect == false ? Color.red.opacity(0.5) :
                                                Color.primary.opacity(0.1))
                                    .cornerRadius(12)
                                    .font(.title2)
                            }
                        }
                        .padding()
                        .background(Color.gray.opacity(0.2))
                        .cornerRadius(24)
                        
                        Text(previousName)
                            .font(.caption)
                            .foregroundColor(.gray)
                        
                        HStack(spacing: 12) {
                            Button(action: {
                                isShownLearnWhy = true
                            }) {
                                Text("Why?")
                            }
                            
                            Button(action: {
                                pickNewChord()
                            }) {
                                Text("Pick Another Chord")
                            }
                        }
                    }
                    .scaleEffect(oldCardScale)
                    .opacity(oldCardOpacity)
                    .blur(radius: oldCardBlur)

                    VStack {
                        HStack {
                            ForEach(targetChord, id: \.self) { note in
                                Text(note)
                                    .padding()
                                    .padding(.horizontal)
                                    .background(selectedNotes.contains(note) ? Color.green.opacity(0.8) :
                                                chordCorrect == false ? Color.red.opacity(0.8) :
                                                Color.primary.opacity(0.1))
                                    .cornerRadius(12)
                                    .font(.title2)
                            }
                        }
                        .padding()
                        .background(Color.gray.opacity(0.2))
                        .cornerRadius(24)
                        Text(chordName)
                            .font(.caption)
                            .foregroundColor(.gray)
                        
                        HStack(spacing: 12) {
                            Button(action: {
                                isShownLearnWhy = true
                            }) {
                                Text("Why?")
                            }
                            
                            Button(action: {
                                pickNewChord()
                            }) {
                                Text("Pick Another Chord")
                            }
                        }
                    }
                    .scaleEffect(newCardScale)
                    .opacity(newCardOpacity)
                    .blur(radius: newCardBlur)
                }
                
                Spacer()
                
                VStack(spacing: 8) {
                    
                    // Sharps
                    HStack(spacing: 12) {
                        ForEach(["C#","D#","F#","G#","A#"], id: \.self) { note in
                            
                            // Checking compatibility for Liquid Glass
                            if #available(iOS 26, *) {
                                Button(note) {
                                    noteTapped(note)
                                }
                                .padding(20)
                                .glassEffect()
                                .font(.title)
                                .foregroundColor(.primary)
                            } else {
                                Button(note) {
                                    noteTapped(note)
                                }
                                .padding(20)
                                .background(Color.gray.opacity(0.2))
                                .clipShape(Circle())
                                .font(.title)
                                .foregroundColor(.primary)
                            }
                        }
                    }
                    
                    // Natural notes
                    HStack(spacing: 12) {
                        ForEach(["C","D","E","F","G","A","B"], id: \.self) { note in
                            Button(note) {
                                noteTapped(note)
                            }
                            .padding(24)
                            .font(.title)
                        }
                    }
                }
            }
            .padding()
            .sheet(isPresented: $isShownWhatIs) {
                WhatIs()
            }
            .sheet(isPresented: $isShownLearnWhy) {
                LearnWhy()
            }
            .onAppear {
                pickNewChord()
            }
        }
    }
    
    //MARK: Functions
    func pickNewChord() {
        var next: (name: String, notes: [String])
        
        repeat {
            next = allChords.randomElement()!
        } while next.notes == targetChord
        
        // Animations
        previousChord = targetChord
        previousName = chordName
        targetChord = next.notes
        chordName = next.name
        selectedNotes.removeAll()
        chordCorrect = nil

        oldCardScale = 1
        oldCardOpacity = 1
        oldCardBlur = 0

        newCardScale = 0
        newCardOpacity = 0
        newCardBlur = 8

        withAnimation(.spring(response: 0.6, dampingFraction: 0.6, blendDuration: 0.3)) {
                oldCardScale = 0
                oldCardOpacity = 0
                oldCardBlur = 4

                newCardScale = 1
                newCardOpacity = 1
                newCardBlur = 0
        }
    }

    func noteTapped(_ note: String) {
        AudioManager.shared.play(note)
        
        if selectedNotes.contains(note) {
            return
        }
        
        let impact = UIImpactFeedbackGenerator(style: .light)
        
        impact.impactOccurred()
        selectedNotes.append(note)
        
        // Failure
        if Set(selectedNotes).isSubset(of: Set(targetChord)) {
            chordCorrect = nil
        } else {
            chordCorrect = false
            
            print("Chord: failure")
            
            let error = UINotificationFeedbackGenerator()
            error.notificationOccurred(.error)
            DispatchQueue.main.asyncAfter(deadline: .now() + 0.5) {
                selectedNotes.removeAll()
                chordCorrect = nil
            }
            
            return
        }
        
        // Success
        if selectedNotes.count == targetChord.count && Set(selectedNotes) == Set(targetChord) {
                chordCorrect = true
            
                print("Chord: success")
            
                AudioManager.shared.playChord(targetChord)
                let success = UINotificationFeedbackGenerator()
                success.notificationOccurred(.success)
                DispatchQueue.main.asyncAfter(deadline: .now() + 0.5) {
                        pickNewChord()
                }
        }
    }
}
