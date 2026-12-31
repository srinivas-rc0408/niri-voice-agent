# Open Hands: desktop agent

Press `Mod+H`, say what you want, and it happens on your own desktop. It opens apps, clicks buttons, fills in fields, searches, plays, copies
and pastes. Speech, thinking and reading the screen all run on your computer. There is no account and no cloud model.

It is made for [niri](https://github.com/YaLTeR/niri) on Linux.

![The panel while it listens, works and is done](docs/panel.png)

*The panel, with sample text: it listens, it works, it is done.*

> This is not [OpenHands](https://github.com/OpenHands/OpenHands), the coding agent. The two projects have nothing to do with each other.

## What you can say

| | |
|---|---|
| Apps and windows | "open brave", "move this window to the next workspace", "close telegram" |
| Web | "go to linkedin and search for ai internships", "click on the second tab" |
| Video | "search in youtube the best headset and play the most viewed video", "skip 10 seconds" |
| This page | "summarise this page", "click compose", "show numbers", then "click 7" |
| Terminal | "copy the last two commands output and paste it in claude" |
| Every day | "volume 40", "dim the screen", "how much ram is free", "what is 15 percent of 2400" |
| Reminders | "remind me at 6 pm to call mom", "wake me up at 7", "show my reminders" |
| Again and again | "press refresh 3 times", "check my mail every 5 minutes until Asha answers" |
| Your own words | "save the last three steps as my morning setup", then "run my morning setup" |

"Stop" ends whatever it is doing.

## How it works

```mermaid
flowchart LR
    you([You]) -->|voice| ear[Ears<br>speech to text]
    you -->|typing| panel[Panel]
    ear --> panel --> brain[Brain]
    brain -->|a known command| hand[niri-computer-use]
    brain -->|anything else| plan[Local model<br>picks one step at a time] --> hand
    eyes[Eyes<br>reads text on the screen] --> brain
    hand --> desk([Your desktop])
```

1. **Known commands need no AI.** They are matched by rules, so they start at once and always do the same.
   [`tests/requests.txt`](tests/requests.txt) has 136 everyday requests, and 120 of them are done this way. Check it: `python3 tests/coverage.py`.
2. **Everything else goes to a local model** in Ollama. It sees the names of the buttons on the screen and may answer only with one action from
   a fixed list. It cannot run commands.
3. **[niri-computer-use](https://github.com/ayagmar/niri-computer-use) does the pressing**, with its own stop key and rules.

More in [docs/how-it-works.md](docs/how-it-works.md).

## Safety

- **You are asked** before it sends to people, pays, deletes or posts. The program decides that, not the model.
- **It never types into a terminal.** Commands from an AI answer are shown first and run only after your yes. Risky ones need a click.
- **The parts that think, hear and see are locked in** by the kernel (Landlock). They cannot open your Documents or Downloads, and the only
  address they can reach is the model on this computer.
- **`Mod+Shift+Escape` stops it at once.** The agent cannot press that key.

What this does not protect you from is in [SECURITY.md](SECURITY.md). Please read it before you let any program use your desktop.

## Install

You need:

- niri 26.04 and Linux 6.7 or newer
- [niri-computer-use](https://ayagmar.github.io/niri-computer-use/) 0.2 or newer
- about 5 GB of disk space. It was made on a laptop with a 4 GB graphics card and 16 GB of memory

On Arch:

```sh
sudo pacman -S --needed ollama uv python-gobject python-cairo gtk3 gtk-layer-shell adwaita-icon-theme inter-font \
  libpulse wtype wl-clipboard playerctl libnotify swayidle cage at-spi2-core
sudo systemctl enable --now ollama
git clone https://github.com/srinivas-rc0408/Open-Hands--Destop-agent.git ~/open-hands-desktop
cd ~/open-hands-desktop
./install.sh
```

With an NVIDIA card, install `ollama-cuda` instead of `ollama`.

`install.sh` checks what is missing, links the programs into `~/.local/bin` and downloads the speech model and the language model. It uses no
sudo and does not change your config. At the end it names two small files with lines to add yourself: the keys for niri, and one line for
Ghostty if it should read your terminal.

To see whether everything works on your computer (it clicks nothing):

```sh
s10-hand --check
```

To remove it: `./install.sh --uninstall`

## Settings

| Command | What it does |
|---|---|
| `s10-hand-setup --allow off` | starts without the Allow click each time |
| `s10-hand-setup --exam qwen3.5:4b` | tries another model on 22 test screens and keeps the best one |
| `s10-hand-brain --plans "your request"` | shows how it would split a request, without doing it |

What it knows about you is in `~/.local/share/s10-hand`, as plain files that only you can read. Delete the folder and it is gone.

## Limits

- It works on niri 26.04 only. It was made and used on one Arch laptop, so expect rough edges elsewhere.
- It understands English.
- It reads the terminal only in Ghostty. Everything else works with any terminal.
- The background desk uses Brave.
- Apps that hide the names of their buttons are read from the picture, which is slower and less exact.
- YouTube search reads YouTube's result page. It can break when YouTube changes that page.
- A small local model makes mistakes with long tasks. Watch it when it matters.

## Thanks to

[niri](https://github.com/YaLTeR/niri), [niri-computer-use](https://github.com/ayagmar/niri-computer-use), [Ollama](https://ollama.com),
[Qwen](https://github.com/QwenLM), [sherpa-onnx](https://github.com/k2-fsa/sherpa-onnx), [Silero VAD](https://github.com/snakers4/silero-vad) and
[RapidOCR](https://github.com/RapidAI/RapidOCR). They are downloaded separately and keep their own licences.

## Licence

[MIT](LICENSE). Want to change something? Start with [CONTRIBUTING.md](CONTRIBUTING.md).
