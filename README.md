# TheWyde

A mid/side stereo widener VST3 and standalone app that does not cause phasing.

Everything is done to the side (L minus R) signal only. The mid (L plus R) signal is never delayed, filtered or phase-shifted, so the
mono sum of the output equals the mono sum of the input and nothing combs out when a mix is folded to mono. No Haas-style delays are used.
The test suite checks this directly.

This is an independent design and is not affiliated with or endorsed by any hardware or software maker.

## Controls
* **Width** 0 to 200 % (100 % = unchanged, 0 % = mono). **Mid** and **Side** trim in dB.
* **Bass Mono** (20 Hz = off, up to 500 Hz): 4th-order high-pass on the side, so low end stays centred.
* **Air**: up to +9 dB side-only high shelf at 6 kHz for open top end.
* **Spread**: blends in an all-pass phase-rotated copy of the side for a more enveloping feel; still mono safe.
* **Output**; correlation meters show the stereo correlation before and after (red = out of phase). 9 presets. Resizable window.
* A mono input is fed to both sides (it has no side signal, so it stays mono).

## Presets
The bar at the top of the window lists the factory presets and **Your presets**. **<** and **>** step through them. **Save** asks for
a name and stores all the current settings in `Documents / uFx Presets / TheWyde` (a small `.ufxpreset` file, safe to copy to another
computer); **Delete** moves one of your presets to the trash, and **Open the presets folder** shows them. The same presets appear in
the TheWyde built into The Workshop.

## Build
Push to GitHub; Actions builds the VST3 and standalone app with JUCE 8, runs the DSP test and builds a Windows installer.
Manufacturer: uFx (`uFx1`), plugin code `Wyde`.
