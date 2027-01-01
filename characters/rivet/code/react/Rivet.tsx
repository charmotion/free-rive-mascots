// npm i @rive-app/react-canvas
import { forwardRef, useEffect, useImperativeHandle } from "react";
import { useRive } from "@rive-app/react-canvas";

const MOOD = { idle: 0, happy: 1, wave: 2, thinking: 3, sad: 4, loading: 5, listening: 6, talking: 7, sleeping: 8, attention: 9 } as const;
export type RivetMood = keyof typeof MOOD;
/** One-shots: play once, then return to the current mood (`exit` stays hidden until `enter`). */
export type RivetReaction = "success" | "error" | "yes" | "no" | "enter" | "exit";
export type RivetHandle = { play: (reaction: RivetReaction) => void };

/**
 * Put rivet.riv in /public. Uses Data Binding (Rive's recommended API): the
 * `Character` view model drives CharacterViewModelMachine.
 * Loops via the `mood` prop; one-shots via ref.current.play("success").
 */
export const Rivet = forwardRef<RivetHandle, { mood?: RivetMood; size?: number }>(function Rivet(
  { mood = "idle", size = 320 },
  ref,
) {
  const { rive, RiveComponent } = useRive({
    src: "/rivet.riv",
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
export function RivetLaunch({ size = 320 }: { size?: number }) {
  const { RiveComponent } = useRive({ src: "/rivet.riv", stateMachine: "LaunchStateMachine", autoplay: true });
  return <RiveComponent style={{ width: size, height: size }} />;
}
