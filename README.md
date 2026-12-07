# Launchkey Seq

Ableton Live control surface script for the Novation Launchkey MK3: everything the stock
Launchkey MK3 script does, plus a 16-step drum sequencer on the pads (like the Launchkey MK4's).

**[Download the user guide (PDF)](docs/Launchkey-Seq-User-Guide.pdf)**

## User guide

### What you need

- Ableton Live 12 (tested with 12.4)
- Novation Launchkey MK3 (tested with the 37-key model)

### 1. Install

On macOS:

```bash
git clone https://github.com/zayansalman/launchkey-mk3-step.git
cd launchkey-mk3-step
./install.sh
```

On Windows, download this repo, copy the `Launchkey_MK3_Step` folder to
`Documents\Ableton\User Library\Remote Scripts` and rename it `Launchkey_Seq`.

### 2. Set up Live

1. Restart Live.
2. Open **Settings → Link, Tempo & MIDI**.
3. In the Launchkey's row, set:
   - Control Surface: **Launchkey Seq**
   - Input: **Launchkey MK3 37 (LKMK3 DAW Out)**
   - Output: **Launchkey MK3 37 (LKMK3 DAW In)**

### 3. Make your first beat

1. In Session View, select a MIDI track with a Drum Rack.
2. Hold **Shift** and press the **5th pad on the bottom row** (Custom Mode 1). The screen shows
   *Step Sequencer* and the drum's name.
3. Tap pads to add hits. The first tap on an empty slot creates a one-bar clip.
4. Press **Play** in Live and launch the clip if it isn't already playing.
5. Press **▲** or **▼** to move to another drum, and keep tapping.

To leave, tap **Shift** on its own, or pick another pad mode.

### Pads and buttons

| Do this | What happens |
| --- | --- |
| Tap an empty pad | Adds a hit. Top row is steps 1–8, bottom row 9–16. |
| Tap a lit pad | Removes the hit. |
| Hold **►** (right of the pads) and tap a step | Accents the hit, or un-accents it. |
| **▲** / **▼** | Next / previous drum (loaded Drum Rack pads only). |
| Hold one or more steps and turn pot 1, 4 or 5 | Changes velocity, length or chance for those hits only. |

### Pots

| Pot | Name | What it does | Range |
| --- | --- | --- | --- |
| 1 | Velocity | How hard the selected drum hits (accents stay on top) | 1–127 |
| 2 | Accent | How much louder accented hits are, whole clip | +0 to +127 |
| 3 | Swing | Delays the selected drum's off-beat 16ths | 50% (straight) – 75% |
| Shift + 3 | Swing | The same swing for every drum | 50% – 75% |
| 4 | Length | Note length of the selected drum, as a share of one step | 10% – 400% |
| 5 | Chance | How often the selected drum's hits play | 1% – 100% |
| 6 | Steps | How much time one pad covers | 1/32, 1/16T, 1/16, 1/8T, 1/8, 1/4 |
| 7 | Page | Which part of a longer clip the pads show | Depends on clip length |
| 8 | Bars | Loop length (making it longer copies the pattern) | 1, 2, 4, 8 |

The pots jump to their physical position as soon as you turn them.

### Pad colours

| Colour | Meaning |
| --- | --- |
| Track colour | Hit |
| White | Accented hit |
| Grey | Playhead on an empty step |
| Green | Playhead on a hit |
| Dim | Beat marker |
| Off | Empty step, or past the end of the loop |

### If something's wrong

| Problem | Fix |
| --- | --- |
| **Launchkey Seq** isn't in the list | Run `./install.sh` again and restart Live. |
| Screen says *Load a Drum Rack* | Select a track that has a Drum Rack. |
| Screen says *Pick empty slot* | Select an empty clip slot on the drum track. |
| Screen says *no 16ths* | Swing only moves off-beat 16ths. Add some (pads 2, 4, 6… at 1/16). |
| Pots do nothing | Switch the pots out of the Custom pot modes. |
| The pads left step mode by themselves | Tapping Shift on its own leaves it. Press Shift + 5th pad to return. |
| An Arrangement View clip won't show | The sequencer edits Session View clips only. |

### Good to know

- Live's Undo works on everything the sequencer does.
- Holding Device Select or using the **…** button returns to the sequencer afterwards.
- Swing keeps hits on the beat and the "and" on the grid. A hit swung into the next one of the
  same drum is shortened, and gets its length back when you turn swing down.
- Turning the swing pot also selects the moved notes in Live's clip view.
- At 1/16 the 16 pads are one bar, at 1/32 half a bar, at 1/8 two bars.
- Accents are saved in the clip as release velocity 127, which Drum Racks ignore.

## Tests

```bash
python3.11 -m unittest discover tests
```

- `tests/test_step_grid.py`, `test_knobs.py`, `test_pattern.py`: timing, pot and note-editing rules.
- `tests/test_surface_sim.py`, `test_dev_bridge_sim.py`: the real Launchkey MK3 script from the
  installed Live app, run in a simulated Live with the Launchkey's exact MIDI. They need Python
  3.11 (Live's version) and Ableton Live 12, and are skipped otherwise.
- `tests/live/run_live_test.py`: the same checks inside a running Live with the Launchkey
  connected. Install with `./install.sh --dev-bridge`, open Live with Launchkey Seq selected, run
  `python3 tests/live/run_live_test.py`, then `./install.sh` again to remove the test hook. It adds
  and removes a test track and mutes the master while it runs.

## License

MIT, see [LICENSE](LICENSE). Issues and pull requests are welcome.

Launchkey Seq builds on the Launchkey MK3 script that comes with Ableton Live: it loads that
script from your Live installation and includes none of Ableton's code. It isn't affiliated with
or endorsed by Novation, Ableton or Roland. Launchkey is a trademark of Focusrite Audio
Engineering, Ableton Live of Ableton AG, and TR-909 of Roland Corporation.
