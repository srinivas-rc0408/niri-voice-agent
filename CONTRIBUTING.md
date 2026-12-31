# Contributing

**It misunderstood you?** That is the most useful report. Open an issue with the exact words and what you expected.

## Try your change

No desktop, model or network needed:

```sh
python3 -m unittest tests/test_hand.py      # must pass
python3 tests/coverage.py --missed          # the count must not go down
python3 bin/s10-hand-brain "skip 10 seconds"        # how one request is understood
```

## Where things are

| File | What it does |
|---|---|
| `bin/s10-hand` | the panel, the pointer, and what needs access to your desktop |
| `bin/s10-hand-brain` | understands requests, plans, asks, acts. In the lock-box |
| `bin/s10-hand-ear` | speech to text. In the lock-box |
| `bin/s10-hand-see` | text on the screen. In the lock-box |
| `bin/s10-hand-kit` | GTK building blocks |
| `bin/s10-hand-setup` | downloads and tests |

## Rules

- A new sentence it should understand needs a line in `tests/requests.txt` and a test.
- Rules first, model second. If a request can be matched exactly, it should not need the AI.
- Nothing that sends, pays, deletes or publishes without asking. Nothing typed into a terminal.
- Nothing personal in tests: no real names, mails or paths.
- The Python programs use the standard library and GTK only. Ears and eyes have an environment of their own.
