import SwiftUI
import RiveRuntime   // Swift Package: https://github.com/rive-app/rive-ios

/// New Apple runtime (async, Data Binding). The `Character` view model drives
/// CharacterViewModelMachine. Uses PebbleMood / PebbleReaction from PebbleView.swift.
/// Add pebble.riv to the app bundle.
@MainActor
final class PebbleCharacter: ObservableObject {
    @Published private(set) var rive: Rive?
    private var instance: ViewModelInstance?

    func load() async throws {
        let worker = try await Worker()
        let file = try await File(source: .local("pebble", Bundle.main), worker: worker)
        let artboard = try await file.createArtboard()
        let instance = try await file.createViewModelInstance(.viewModelDefault(from: .artboardDefault(artboard)))
        let stateMachine = try await artboard.createStateMachine("CharacterViewModelMachine", binding: instance)
        self.instance = instance
        rive = try await Rive(file: file, artboard: artboard, stateMachine: stateMachine)
    }

    func setMood(_ mood: PebbleMood) {
        instance?.setValue(of: NumberProperty(path: "mood"), to: Float(mood.rawValue))
    }

    /// e.g. `character.play(.success)` after a save.
    func play(_ reaction: PebbleReaction) {
        instance?.fire(trigger: TriggerProperty(path: reaction.rawValue))
    }
}

struct PebbleNewRuntimeView: View {
    @ObservedObject var character: PebbleCharacter
    var mood: PebbleMood = .idle

    var body: some View {
        RiveUIViewRepresentable(rive: character.rive)
            .aspectRatio(1, contentMode: .fit)
            .task {
                if character.rive == nil { try? await character.load() }
                character.setMood(mood)
            }
            .onChange(of: mood) { _, new in character.setMood(new) }
    }
}
