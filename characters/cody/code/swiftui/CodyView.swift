import SwiftUI
import RiveRuntime   // Swift Package: https://github.com/rive-app/rive-ios

// Legacy Apple runtime (RiveViewModel + state machine inputs). For the new
// async runtime with Data Binding, see CodyNewRuntimeView.swift.

/// Mood values for the CharacterStateMachine `mood` number input.
enum CodyMood: Double {
    case idle = 0, happy = 1, wave = 2, thinking = 3, sad = 4, loading = 5, listening = 6, talking = 7, sleeping = 8, attention = 9
}

struct CodyView: View {
    @StateObject var character = RiveViewModel(
        fileName: "cody",                      // add cody.riv to the app bundle
        stateMachineName: "CharacterStateMachine"
    )
    var mood: CodyMood = .idle

    var body: some View {
        character.view()
            .aspectRatio(1, contentMode: .fit)
            .onAppear { character.setInput("mood", value: mood.rawValue) }
            .onChange(of: mood) { _, new in character.setInput("mood", value: new.rawValue) }
    }
}

/// Launch / splash: plays `launch` once, then settles into idle.
struct CodyLaunchView: View {
    @StateObject private var launch = RiveViewModel(fileName: "cody", stateMachineName: "LaunchStateMachine")
    var body: some View { launch.view().aspectRatio(1, contentMode: .fit) }
}
