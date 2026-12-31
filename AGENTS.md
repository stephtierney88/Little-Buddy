# Little Buddy operator quick start

This repository is the independent Windows companion. The shared engine is in `buddy/`. Start in this folder. Read only the task-relevant sections of [the full guide](buddy/README_LITTLE_BUDDY.md) and [the command reference](buddy/for_skydiver.md). This application needs no model key or Aurora login. It accepts short display instructions.

Look for `entry.property_links` before using [typed links](buddy/docs/notes/aurora_buddy_property_links.md). Recheck live part and link IDs after loading a scene. `unlink ID restore` resumes the previous motor.

## Check setup

- From the extracted root, run `.\Setup.cmd --no-pause` for the ordinary Windows install. It creates `buddy\.venv`, installs three dependencies and checks a transparent frame. With an existing suitable Python, run `python -B examples/check.py` instead. The test opens no desktop window. Expect three accepted effects and one ignored duplicate.
- Use `.\LittleBuddy.cmd --live-ink --ink-guide` to inspect the installed catalog. The wrapper runs inside `buddy/`. For a saved offline frame use the sample [JSON lines](buddy/assets/little_buddy/flow-lab.jsonl) with `--live-ink --headless --frame NEW.png` and choose a new output path.
- For a human typing directly, open `.\Cinder.cmd` and let them choose **Show**. Use one controller at a time.

## Drive Live Ink from an assistant

Launch `.\LittleBuddy.cmd --live-ink --ink-stdio --seconds 180` with UTF-8 input and output attached. For a harness that starts Python directly, use `.\buddy\.venv\Scripts\python.exe -E -s -B buddy\aurora_little_buddy.py --live-ink --ink-stdio --seconds 180`. Keep the process and both pipes open. Read replies continuously.

1. Wait for `waiting`. Tell the person to choose **Show**. Wait for `ready`. The pipe cannot arm the display.
2. Write one JSON object and a newline, flush, then wait for the corresponding reply. The following is a short example. Pause between effects so the person can see them.
3. Each line starts with a unique decision ID. Retry an uncertain instruction with the same ID and content. A matching duplicate does nothing. A changed instruction needs a fresh ID. A receipt describes admission. Ask for feedback or a permitted on-demand image if visual placement is uncertain.
4. Use `status` to check active references. Controls use the latest revision. Stop on trouble, a hidden or changed target, an instruction to stop, or timeout. On `{"stop":true}`, keep reading. A visible controller sends `hidden` before `ended`. Close the pipes on `ended` or EOF. An external AI session or recorder has its own Stop control.

```jsonl
{"tools":true}
{"status":true}
{"line":"r flow stream 18 28 47 19 83 28 @mint"}
{"line":"p flow particles 18 48 54 57 83 48 @gold"}
{"line":"w flow wave 18 73 83 73 amp=22 wavelength=122 @sky"}
{"line":"owl face wink"}
{"status":true}
{"line":"turn flow reverse r@1"}
{"status":true}
{"line":"end1 flow stop r@2"}
{"line":"end2 flow stop p@1"}
{"line":"end3 flow stop w@1"}
{"stop":true}
```

Use current-area X and Y percentages with the origin at top left. The timed flow examples expire after 24 seconds. If they have expired, skip the stale control. A numeric command such as `flow 60` adjusts an existing turbine. `path` draws ink. `route` moves Cinder. `flow stream`, `flow particles` and `flow wave` animate an independent path. The older `--codex` interface uses a different vocabulary and 0–1000 units. Keep those two protocols separate.

The optional desktop 3D path adds Chrome and Playwright. A helper without a long-lived pipe can still give the person numbered lines to enter by hand. No billing change, background monitoring or automatic screenshots are needed to run the examples.
