import SwiftUI

struct PianoNote: Identifiable, Hashable {
    let id = UUID()
    let frenchName: String
    let midi: Int
    let isBlack: Bool
}

struct ContentView: View {
    @StateObject private var player = TonePlayer()
    @State private var selectedTab = 0
    @State private var lessonStep = 0
    @State private var lastPlayed = "Touche une note"

    private let notes: [PianoNote] = [
        .init(frenchName: "Do", midi: 60, isBlack: false),
        .init(frenchName: "Do#", midi: 61, isBlack: true),
        .init(frenchName: "Ré", midi: 62, isBlack: false),
        .init(frenchName: "Ré#", midi: 63, isBlack: true),
        .init(frenchName: "Mi", midi: 64, isBlack: false),
        .init(frenchName: "Fa", midi: 65, isBlack: false),
        .init(frenchName: "Fa#", midi: 66, isBlack: true),
        .init(frenchName: "Sol", midi: 67, isBlack: false),
        .init(frenchName: "Sol#", midi: 68, isBlack: true),
        .init(frenchName: "La", midi: 69, isBlack: false),
        .init(frenchName: "Sib", midi: 70, isBlack: true),
        .init(frenchName: "Si", midi: 71, isBlack: false),
        .init(frenchName: "Do", midi: 72, isBlack: false)
    ]

    // Début simplifié de la version facile d'« Avia Renanot — Tunis » (do majeur)
    private let lesson: [(name: String, midi: Int)] = [
        ("Sol", 67), ("Sol", 67), ("Do", 72), ("Si", 71),
        ("Sib", 70), ("La", 69), ("Sib", 70), ("Do", 72),
        ("Si", 71), ("Sib", 70), ("La", 69), ("Sib", 70),
        ("Do", 72), ("Si", 71), ("Sib", 70), ("La", 69)
    ]

    var body: some View {
        TabView(selection: $selectedTab) {
            pianoView
                .tabItem { Label("Piano", systemImage: "pianokeys") }
                .tag(0)
            lessonView
                .tabItem { Label("Leçon", systemImage: "music.note.list") }
                .tag(1)
            scoreView
                .tabItem { Label("Partition", systemImage: "doc.text") }
                .tag(2)
        }
        .tint(.blue)
    }

    private var pianoView: some View {
        NavigationStack {
            VStack(spacing: 24) {
                Text(lastPlayed)
                    .font(.title2.bold())
                    .frame(maxWidth: .infinity)
                    .padding()
                    .background(.blue.opacity(0.12), in: RoundedRectangle(cornerRadius: 16))
                keyboard(highlightedMidi: nil)
                Text("Clavier d'une octave, avec le nom des notes en français.")
                    .foregroundStyle(.secondary)
                    .multilineTextAlignment(.center)
            }
            .padding()
            .navigationTitle("Piano Facile")
        }
    }

    private var lessonView: some View {
        NavigationStack {
            VStack(spacing: 24) {
                Text("Avia Renanot — Tunis")
                    .font(.title.bold())
                Text("Version facile en do majeur")
                    .foregroundStyle(.secondary)
                if lessonStep < lesson.count {
                    Text("Joue : \(lesson[lessonStep].name)")
                        .font(.largeTitle.bold())
                        .foregroundStyle(.blue)
                    ProgressView(value: Double(lessonStep), total: Double(lesson.count))
                    Text("Note \(lessonStep + 1) sur \(lesson.count)")
                        .foregroundStyle(.secondary)
                } else {
                    Text("Bravo, leçon terminée ! 🎉")
                        .font(.title.bold())
                    Button("Recommencer") { lessonStep = 0 }
                        .buttonStyle(.borderedProminent)
                }
                keyboard(highlightedMidi: lessonStep < lesson.count ? lesson[lessonStep].midi : nil)
            }
            .padding()
            .navigationTitle("Leçon")
        }
    }

    private var scoreView: some View {
        NavigationStack {
            List {
                Section("Morceau") {
                    LabeledContent("Titre", value: "Avia Renanot — Tunis")
                    LabeledContent("Tonalité facile", value: "Do majeur")
                    LabeledContent("Mesure", value: "4/4")
                    LabeledContent("Tempo", value: "108")
                }
                Section("Accords principaux") {
                    Text("Do  •  Sol  •  Lam  •  Rém  •  Sib")
                        .font(.title3.bold())
                }
                Section("Conseil") {
                    Text("Commence lentement, main droite seule. Quand la mélodie est sûre, ajoute un accord par mesure à la main gauche.")
                }
            }
            .navigationTitle("Partition")
        }
    }

    private func keyboard(highlightedMidi: Int?) -> some View {
        let whiteNotes = notes.filter { !$0.isBlack }
        return GeometryReader { geo in
            let whiteWidth = geo.size.width / CGFloat(whiteNotes.count)
            ZStack(alignment: .topLeading) {
                HStack(spacing: 1) {
                    ForEach(whiteNotes) { note in
                        Button {
                            tap(note)
                        } label: {
                            VStack {
                                Spacer()
                                Text(note.frenchName)
                                    .font(.caption.bold())
                                    .foregroundStyle(.black)
                                    .padding(.bottom, 10)
                            }
                            .frame(width: whiteWidth - 1, height: 230)
                            .background(highlightedMidi == note.midi ? Color.yellow : Color.white)
                            .overlay(RoundedRectangle(cornerRadius: 6).stroke(.gray.opacity(0.5)))
                            .clipShape(RoundedRectangle(cornerRadius: 6))
                        }
                        .buttonStyle(.plain)
                    }
                }
                ForEach(Array(notes.enumerated()), id: \.element.id) { _, note in
                    if note.isBlack {
                        let whitesBefore = notes.prefix { $0.midi < note.midi && !$0.isBlack }.count
                        Button {
                            tap(note)
                        } label: {
                            VStack {
                                Spacer()
                                Text(note.frenchName)
                                    .font(.caption2.bold())
                                    .foregroundStyle(.white)
                                    .padding(.bottom, 8)
                            }
                            .frame(width: whiteWidth * 0.62, height: 145)
                            .background(highlightedMidi == note.midi ? Color.orange : Color.black)
                            .clipShape(RoundedRectangle(cornerRadius: 5))
                        }
                        .buttonStyle(.plain)
                        .offset(x: CGFloat(whitesBefore) * whiteWidth - whiteWidth * 0.31)
                    }
                }
            }
        }
        .frame(height: 230)
    }

    private func tap(_ note: PianoNote) {
        player.play(midi: note.midi)
        lastPlayed = note.frenchName
        if selectedTab == 1, lessonStep < lesson.count, note.midi == lesson[lessonStep].midi {
            lessonStep += 1
        }
    }
}

#Preview {
    ContentView()
}
