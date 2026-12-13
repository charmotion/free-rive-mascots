# Free Rive mascots: Owly, Gummo and Kiko

Three free [Rive](https://rive.app) character animations, each with a ready state machine and 10 moods. Drop a `.riv` into your web, React, iOS, Android or Flutter app, set one number, and the character reacts.

**[Live demo](https://charmotion.github.io/free-rive-mascots/)** · [Rive Marketplace](https://rive.app/@charmotion/) · Made with [Charmotion](https://charmotion.app)

| Owly | Gummo | Kiko |
|:---:|:---:|:---:|
| <img src="characters/owly/owly-preview.gif" width="220" alt="Owly, an owl mascot, waving, smiling, thinking and sleeping"> | <img src="characters/gummo/gummo-preview.gif" width="220" alt="Gummo, a green blob mascot, waving, smiling, thinking and sleeping"> | <img src="characters/kiko/kiko-preview.gif" width="220" alt="Kiko, a blue fox mascot, waving, smiling, thinking and sleeping"> |
| [`owly.riv`](characters/owly/owly.riv) · [Remix in Rive](https://rive.app/marketplace/29300-55492-owly-interactive-owl-mascot-with-10-moods/) | [`gummo.riv`](characters/gummo/gummo.riv) · [Remix in Rive](https://rive.app/marketplace/29301-55491-gummo-interactive-blob-mascot-with-10-moods/) | [`kiko.riv`](characters/kiko/kiko.riv) · [Remix in Rive](https://rive.app/marketplace/29302-55490-kiko-interactive-fox-mascot-with-10-moods/) |

## What is inside each file

Every character has the same contract, so you can swap one for another without changing code.

| Name | Type | What it does |
|---|---|---|
| `CharacterStateMachine` | state machine | Number input `mood` (0 to 9) and bool input `accents`. Use it on Flutter, the classic iOS runtime and Android's `RiveAnimationView`. |
| `CharacterViewModelMachine` | state machine | The same moods through data binding: view model `Character`, number property `mood`, bool property `accents`. Use it on the web, in React, in the new iOS runtime and with the Rive Compose API on Android. |
| `LaunchStateMachine` | state machine | Plays the `launch` intro once, then idles. For splash screens and hero sections. |

### Moods

| `mood` | Animation | Good for |
|:---:|---|---|
| 0 | idle | Default, resting |
| 1 | happy | Purchase done, level up, good news |
| 2 | wave | Greeting, onboarding |
| 3 | thinking | "AI is working", processing |
| 4 | sad | Offline, cancelled, nothing found |
| 5 | loading | Loading screens, syncing |
| 6 | listening | Voice or chat assistant is listening |
| 7 | talking | Assistant is answering |
| 8 | sleeping | Empty states, idle timeout |
| 9 | attention | New notification, unread message |

Moods blend into each other. The face acts (eyes look around, blink, squint and smile, the mouth changes shape) and the body bends softly. Some moods show small accents (Z z z, thinking dots, "!", sparkles); set `accents` to `false` to hide them.

## Use it

### Web (no build step)

```html
<canvas id="mascot" width="640" height="640"></canvas>
<script src="https://unpkg.com/@rive-app/canvas@2"></script>
<script>
  const r = new rive.Rive({
    src: "kiko.riv",
    canvas: document.getElementById("mascot"),
    stateMachine: "CharacterViewModelMachine",
    autoBind: true,
    autoplay: true,
    onLoad: () => r.resizeDrawingSurfaceToCanvas(),
  });
  // later, from your app's events:
  function setMood(n) { r.viewModelInstance.number("mood").value = n; }
</script>
```

Serve the page over http (for example `npx serve .`); a `.riv` will not load from `file://`.

### React

```bash
npm i @rive-app/react-canvas
```

Copy `characters/kiko/kiko.riv` to `public/` and `characters/kiko/code/react/Kiko.tsx` to your components, then:

```tsx
<Kiko mood="thinking" size={240} />
```

### SwiftUI

Add `https://github.com/rive-app/rive-ios` with Swift Package Manager, drag `kiko.riv` into the app target and add the two files from `characters/kiko/code/swiftui/`. For a full Xcode project, see [swiftui-mascot-example](https://github.com/charmotion/swiftui-mascot-example).

### Android

Put `kiko.riv` in `res/raw/`. With Jetpack Compose, use the Rive Compose API and set the `mood` property of the `Character` view model (Data Binding); see [jetpack-compose-rive-example](https://github.com/charmotion/jetpack-compose-rive-example). With the older `RiveAnimationView`, state machine inputs still work, though rive-android now marks them deprecated:

```kotlin
riveView.setNumberState("CharacterStateMachine", "mood", 3f) // thinking
```

### Flutter

Add the `rive` package, load the file with `CharacterStateMachine` and set the number input `mood`.

Each character folder also has a plain HTML page with mood buttons in `code/web/`.

## Full examples

Working projects that use these characters (the web ones have a live demo):

| Repo | What it shows |
|---|---|
| [rive-data-binding-example](https://github.com/charmotion/rive-data-binding-example) | Rive Data Binding in plain JavaScript: view model properties, `on()` listeners, manual binding |
| [react-rive-state-machine-example](https://github.com/charmotion/react-rive-state-machine-example) | React state drives the character, with Data Binding hooks and `useStateMachineInput` |
| [animated-ai-chatbot-avatar](https://github.com/charmotion/animated-ai-chatbot-avatar) | A chat avatar that listens, thinks, talks while the reply streams and sleeps when idle |
| [rive-loading-animation](https://github.com/charmotion/rive-loading-animation) | A character as a loading animation: loading while `fetch()` runs, then happy or sad, a loading button and a page preloader |
| [nextjs-rive-animation-example](https://github.com/charmotion/nextjs-rive-animation-example) | Next.js App Router: a `"use client"` Rive component rendered from a Server Component, `next/dynamic`, self-hosted WASM |
| [swiftui-mascot-example](https://github.com/charmotion/swiftui-mascot-example) | SwiftUI and Xcode |
| [jetpack-compose-rive-example](https://github.com/charmotion/jetpack-compose-rive-example) | Android and Jetpack Compose: the Rive Compose API with Data Binding, and `setNumberState` on `RiveAnimationView` |

## License

The characters (`.riv` files, posters and preview GIFs) are licensed under [CC BY 4.0](LICENSE): use them in personal and commercial projects, change them, remix them. Give credit, for example "Mascot by Charmotion (charmotion.app)". The code samples are MIT, see [LICENSE-CODE](LICENSE-CODE).

## Want your own character?

These three were made with [Charmotion](https://charmotion.app), which turns your own character image or logo into a Rive file like these, with the state machine, code and videos. Charmotion is AI-assisted. It is run by TRY2APP LTD and is not affiliated with Rive.
