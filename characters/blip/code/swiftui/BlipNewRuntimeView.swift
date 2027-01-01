import SwiftUI
import RiveRuntime   // Swift Package: https://github.com/rive-app/rive-ios

/// New Apple runtime (async, Data Binding). The `Character` view model drives
/// CharacterViewModelMachine. Uses BlipMood from BlipView.swift.
/// Add blip.riv to the app bundle.
@MainActor
final class BlipCharacter: ObservableObject {
    @Published private(set) var rive: Rive?
    private var instance: ViewModelInstance?

    func load() async throws {
        let worker = try await Worker()
        let file = try await File(source: .local("blip", Bundle.main), worker: worker)
        let artboard = try await file.createArtboard()
        let instance = try await file.createViewModelInstance(.viewModelDefault(from: .artboardDefault(artboard)))
        let stateMachine = try await artboard.createStateMachine("CharacterViewModelMachine", binding: instance)
        self.instance = instance
        rive = try await Rive(file: file, artboard: artboard, stateMachine: stateMachine)
    }

    func setMood(_ mood: BlipMood) {
        instance?.setValue(of: NumberProperty(path: "mood"), to: Float(mood.rawValue))
    }
}

struct BlipNewRuntimeView: View {
    @ObservedObject var character: BlipCharacter
    var mood: BlipMood = .idle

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
