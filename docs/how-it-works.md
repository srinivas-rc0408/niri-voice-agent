# How it works

## Five programs

| Program | Job | Locked in |
|---|---|---|
| `s10-hand` | The panel and the pointer you see. Clipboard, notifications, terminal, YouTube results | no |
| `s10-hand-brain` | Understands, plans, asks, acts | yes |
| `s10-hand-ear` | Speech to text (Qwen3-ASR and Silero through sherpa-onnx) | yes |
| `s10-hand-see` | Text on the screen (RapidOCR) | yes |
| `niri-computer-use` | Presses, types, lists windows and buttons. A separate project | its own rules |

If the brain or the ears crash, they start again the next time you call.

## From words to action

1. **Clean up.** "hey can you please open brave" becomes "open brave".
2. **Rules.** `reflexes()` tries to understand the whole request, split into steps. If every step is known, it runs at once.
3. **Plan.** Otherwise the model writes down steps. They are compared with your words: names and numbers must match.
4. **Act.** Known steps run directly. For the others the model gets the elements on the screen and picks one action, looks again, and so on.
5. **Remember.** A task that worked is repeated without the model next time. Every button is looked up again, and the model takes over where the screen differs.

## Finding what to press

First by name: apps publish their buttons on the accessibility bus. Where an app gives no names, `s10-hand-see` reads the text on the screen and the
click lands on that text. If the text was read a moment ago, it looks once more before it clicks, because pages move. "Show numbers" is the way out for
buttons without any text.

## Not in your way

- It waits while you type or move the mouse, ten seconds per task at most.
- Long tasks can run on a desk of their own: a second niri without a monitor. Say "in the background".
- It goes back to the workspace you were on.

## The lock-box

`box()` in `s10-hand-brain` uses Landlock, from Linux 6.7. It opens system files for reading, its own data folder for writing, and one TCP port: the
local model. It cannot be undone while the program runs, and it counts for every program started from inside. A small helper that starts
`niri-computer-use` stays outside. It accepts only a few fixed one-letter orders and no text.

## Names

The programs are called `s10-hand` because they come from the author's desktop setup, "S10". If that setup is installed too, its panels are used for
Wi-Fi, sound and power.
