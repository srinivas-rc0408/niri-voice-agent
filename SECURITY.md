# Security

This program can use your desktop as you. Here is what holds it back, and what does not.

## What holds it back

| | |
|---|---|
| Asking first | Sending to people, paying, deleting, posting and signing out need your yes. The check is in the code, before the click. An AI chat needs no extra question when you said "send it". |
| No commands | The model picks from a fixed list of actions. Running a command is not on it. |
| Terminal | Nothing is typed into a terminal. Commands from an AI answer are shown word for word and run after your yes. `sudo`, `rm`, `git push` and the like need a click, a spoken yes is not enough. |
| Lock-box | The brain, ears and eyes run under Landlock: they read system files, desktop settings (themes, app list, niri config) and their own folders. Documents, Downloads and the rest of your home are closed. One network port is open: the local model. |
| Passwords | It does not write into password fields. |
| Stop key | `Mod+Shift+Escape` runs `niri-computer-use stop`. |

## What does not

- **A web page can try to trick the model.** Text on the screen is part of what it reads. The checks above limit the damage, they do not make
  the model immune. Do not leave it alone on pages you don't trust.
- **The panel is not in the lock-box.** It has to use the clipboard, notifications and the terminal. It also asks YouTube for search results.
- **The apps it opens are ordinary apps**, with your sign-ins and the internet.
- **The question before a risky click looks at the words on the button.** A button with an unusual name can slip through.
- **`--allow off` removes one question**: the one before it takes the desktop. Leave it on if other people use your computer.

## What is stored

Everything is in `~/.local/share/s10-hand`: your instructions, facts you told it, routines, reminders and the last 60 tasks with their steps
(`history.jsonl`). The log in `~/.local/state/s10/hand.log` has times and errors, not what you said. Nothing is uploaded.

## Found a problem?

Please report it privately: **Security**, then **Report a vulnerability** on GitHub. Please don't open a public issue for it.
