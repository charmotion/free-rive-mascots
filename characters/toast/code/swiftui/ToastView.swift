import SwiftUI
import RiveRuntime   // Swift Package: https://github.com/rive-app/rive-ios

// Legacy Apple runtime (RiveViewModel + state machine inputs). For the new
// async runtime with Data Binding, see ToastNewRuntimeView.swift.

/// Mood values for the CharacterStateMachine `mood` number input.
enum ToastMood: Double {
    case idle = 0, happy = 1, wave = 2, thinking = 3, sad = 4, loading = 5, listening = 6, talking = 7, sleeping = 8, attention = 9
}

struct ToastView: View {
    @StateObject var character = RiveViewModel(
        fileName: "toast",                      // add toast.riv to the app bundle
        stateMachineName: "CharacterStateMachine"
    )
    var mood: ToastMood = .idle

    var body: some View {
        character.view()
            .aspectRatio(1, contentMode: .fit)
            .onAppear { character.setInput("mood", value: mood.rawValue) }
            .onChange(of: mood) { _, new in character.setInput("mood", value: new.rawValue) }
    }
}

/// Launch / splash: plays `launch` once, then settles into idle.
struct ToastLaunchView: View {
    @StateObject private var launch = RiveViewModel(fileName: "toast", stateMachineName: "LaunchStateMachine")
    var body: some View { launch.view().aspectRatio(1, contentMode: .fit) }
}
