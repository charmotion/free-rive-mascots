import SwiftUI
import RiveRuntime   // Swift Package: https://github.com/rive-app/rive-ios

/// New Apple runtime (async, Data Binding). The `Character` view model drives
/// CharacterViewModelMachine. Uses FrogMood / FrogReaction from FrogView.swift.
/// Add frog.riv to the app bundle.
@MainActor
final class FrogCharacter: ObservableObject {
    @Published private(set) var rive: Rive?
    private var instance: ViewModelInstance?

    func load() async throws {
        let worker = try await Worker()
        let file = try await File(source: .local("frog", Bundle.main), worker: worker)
        let artboard = try await file.createArtboard()
        let instance = try await file.createViewModelInstance(.viewModelDefault(from: .artboardDefault(artboard)))
        let stateMachine = try await artboard.createStateMachine("CharacterViewModelMachine", binding: instance)
        self.instance = instance
        rive = try await Rive(file: file, artboard: artboard, stateMachine: stateMachine)
    }

    func setMood(_ mood: FrogMood) {
        instance?.setValue(of: NumberProperty(path: "mood"), to: Float(mood.rawValue))
    }

    /// e.g. `character.play(.success)` after a save.
    func play(_ reaction: FrogReaction) {
        instance?.fire(trigger: TriggerProperty(path: reaction.rawValue))
    }
}

struct FrogNewRuntimeView: View {
    @ObservedObject var character: FrogCharacter
    var mood: FrogMood = .idle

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
