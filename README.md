# Little Buddy for Windows

Cinder is an owl that can point, fly, draw and explain things over your desktop. Drive the controls yourself, or let Codex or another assistant send commands. The 2D tools work offline without an Aurora installation, sign-in or API key.

[**Download Little Buddy**](https://github.com/stephtierney88/Little-Buddy/releases/download/preview-2026.12.30-r450/Little-Buddy-450.zip) · [Give Codex the controls](#try-it-with-codex) · [Command guide](buddy/for_skydiver.md)

![Animated example of moving arrows, gold particles and a traveling wave along three paths](buddy/assets/little_buddy/flow-demo.gif)

## Start here

Extract the whole ZIP. Double-click **START_HERE.html** for an offline introduction.

| What you want | What to open |
| --- | --- |
| Try the browser lesson without installing anything | **START_HERE.html → Open Riverlight**. Choose **Build it** in a WebGL2 browser. |
| See Cinder on your Windows desktop | Install [Python 3.12 or 3.11](https://www.python.org/downloads/windows/) with Tk. Run **Setup.cmd** once, then **Cinder.cmd**. |
| Use the smaller companion, emotes and speech controls | After setup, open **LittleBuddy.cmd** without arguments. |

Setup uses an isolated Python environment in `buddy\.venv`. It downloads the three packages listed in [requirements](buddy/requirements-little-buddy.txt) and runs a [local check](examples/check.py). The optional desktop 3D renderer uses Chrome and Playwright. See [3D setup](buddy/README_LITTLE_BUDDY.md#add-3d-to-the-desktop) from inside the **buddy** folder.

## Your first effect

Choose **Show → Route → Stream**. Drag a numbered point in the small map, then choose **Start flow**. Use **Reverse**, **Pause** or **Stop flow**. Try **Particles** to follow material or **Wave** to follow a signal. Cinder can fly independently.

You can also paste this line in the main box with **Auto ID** checked, then press **Send**.

```text
flow wave 16 42 83 42 amp=28 wavelength=135 speed=120 @sky
```

**Hide** clears the projection. **Esc** in the controller or **Exit** ends the local session. Artwork normally passes clicks through to your apps. **Grab on screen** temporarily catches clicks on solid handles. **Virtual cursor** leaves the desktop click-through.

## Try it with Codex

Open this extracted folder in Codex. Paste the following.

> Read AGENTS.md and help me run Little Buddy on Windows. Start with the offline 2D check. Tell me when to choose Show. Use Cinder to demonstrate a stream, particles and a wave. Reverse just the stream, then stop the effects. Keep the same IDs for retries. Use the local controller only.

Any assistant that can keep a child process's standard input and output attached can use [the same instructions](AGENTS.md). Otherwise, have it give you one command at a time and paste each into Cinder. An uncertain retry should keep its original ID. For an intentional repeat choose **Fresh ID**, then **Send**. The controller has no built-in conversation model or automatic desktop vision.

## Make one rotor drive another

With the [optional 3D renderer](buddy/README_LITTLE_BUDDY.md), open **Scenes → Examples → Rotor links**. Choose **Show → Play**. Watch the pink dot reverse. When the scene ends, use **Links → Draft restore → Send** to give the mint rotor its original speed.

![A gold rotor driving a faster mint rotor on a different axis](buddy/assets/little_buddy/links-demo.gif)

[Connect parts and flight instruments](buddy/docs/notes/aurora_buddy_property_links.md) · [Shape timing, springs and wobble](buddy/docs/notes/aurora_buddy_motion.md)

## More to explore

- [Flow commands, options and timing](buddy/docs/notes/aurora_buddy_flow.md)
- [Bézier curves and virtual cursor](buddy/docs/notes/aurora_buddy_routes.md)
- [Teach a gesture](buddy/docs/notes/aurora_buddy_gestures.md) and [save a scene](buddy/docs/notes/aurora_buddy_reusable_scenes.md)
- [Full Windows guide](buddy/README_LITTLE_BUDDY.md) and [operator reference](buddy/for_skydiver.md). Run their commands from the **buddy** folder.
- [Aurora](https://github.com/stephtierney88/Aurora-11-04-2026) is the larger project. This standalone release contains the companion, guides, example assets and optional renderer. Its internal filenames retain the Aurora prefix to keep the shared code compatible.

## Optional support

If you enjoy Little Buddy, you can support its creator on [Venmo](https://venmo.com/u/SteveTmeow) or [Cash App](https://cash.app/$SteveJT88). This is entirely optional. The same links are tucked under **Guide → Support** and **Say & tune → Support**.

Windows preview 450 · [Source and third-party notices](NOTICES.md) · [Release](https://github.com/stephtierney88/Little-Buddy/releases/tag/preview-2026.12.30-r450)
