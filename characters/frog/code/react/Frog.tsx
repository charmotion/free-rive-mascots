// npm i @rive-app/react-canvas
import { forwardRef, useEffect, useImperativeHandle } from "react";
import { useRive } from "@rive-app/react-canvas";

const MOOD = { idle: 0, happy: 1, wave: 2, thinking: 3, sad: 4, loading: 5, listening: 6, talking: 7, sleeping: 8, attention: 9 } as const;
export type FrogMood = keyof typeof MOOD;
/** One-shots: play once, then return to the current mood (`exit` stays hidden until `enter`). */
export type FrogReaction = "success" | "error" | "yes" | "no" | "enter" | "exit";
export type FrogHandle = { play: (reaction: FrogReaction) => void };

/**
 * Put frog.riv in /public. Uses Data Binding (Rive's recommended API): the
 * `Character` view model drives CharacterViewModelMachine.
 * Loops via the `mood` prop; one-shots via ref.current.play("success").
 */
export const Frog = forwardRef<FrogHandle, { mood?: FrogMood; size?: number }>(function Frog(
  { mood = "idle", size = 320 },
  ref,
) {
  const { rive, RiveComponent } = useRive({
    src: "/frog.riv",
    stateMachine: "CharacterViewModelMachine",
    autoBind: true,
    autoplay: true,
  });
  useEffect(() => {
    const prop = rive?.viewModelInstance?.number("mood");
    if (prop) prop.value = MOOD[mood];
  }, [rive, mood]);
  useImperativeHandle(ref, () => ({
    play: (reaction) => rive?.viewModelInstance?.trigger(reaction)?.trigger(),
  }), [rive]);
  return <RiveComponent style={{ width: size, height: size }} />;
});

/** Splash / hero intro: plays once, then idles. */
export function FrogLaunch({ size = 320 }: { size?: number }) {
  const { RiveComponent } = useRive({ src: "/frog.riv", stateMachine: "LaunchStateMachine", autoplay: true });
  return <RiveComponent style={{ width: size, height: size }} />;
}
