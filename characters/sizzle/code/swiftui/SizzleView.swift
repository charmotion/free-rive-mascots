import SwiftUI
import RiveRuntime   // Swift Package: https://github.com/rive-app/rive-ios

// Legacy Apple runtime (RiveViewModel + state machine inputs). For the new
// async runtime with Data Binding, see SizzleNewRuntimeView.swift.

/// Mood values for the CharacterStateMachine `mood` number input.
enum SizzleMood: Double {
    case idle = 0, happy = 1, wave = 2, thinking = 3, sad = 4, loading = 5, listening = 6, talking = 7, sleeping = 8, attention = 9
}

/// One-shot triggers: each plays once, then the character returns to its current mood.
/// `exit` leaves it hidden until `enter` fires.
enum SizzleReaction: String {
    case success, error, yes, no, enter, exit
}

struct SizzleView: View {
    @StateObject var character = RiveViewModel(
        fileName: "sizzle",                      // add sizzle.riv to the app bundle
        stateMachineName: "CharacterStateMachine"
    )
    var mood: SizzleMood = .idle

    var body: some View {
        character.view()
            .aspectRatio(1, contentMode: .fit)
            .onAppear { character.setInput("mood", value: mood.rawValue) }
            .onChange(of: mood) { _, new in character.setInput("mood", value: new.rawValue) }
    }

    /// e.g. `view.play(.success)` after a save.
    func play(_ reaction: SizzleReaction) { character.triggerInput(reaction.rawValue) }
}

/// Launch / splash: plays `launch` once, then settles into idle.
struct SizzleLaunchView: View {
    @StateObject private var launch = RiveViewModel(fileName: "sizzle", stateMachineName: "LaunchStateMachine")
    var body: some View { launch.view().aspectRatio(1, contentMode: .fit) }
}
