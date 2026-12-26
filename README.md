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
a name and stores all the current settings in `Documents / Umberfield Presets / TheWyde` (a small `.ufxpreset` file, safe to copy to another
computer); **Delete** moves one of your presets to the trash, and **Open the presets folder** shows them. The same presets appear in
the TheWyde built into The Workshop.

## Build
Push to GitHub; Actions builds the VST3 and standalone app with JUCE 8, runs the DSP test and builds a Windows installer.
Manufacturer: Umberfield Audio (`uFx1`), plugin code `Wyde`.

## Installing (Windows, Mac and Linux)

Every push builds all three on GitHub. Open the run under **Actions** and download from its artifacts:

- **TheWyde-Windows** (from *Build*): run `TheWyde-Setup.exe`. The VST3 goes to `C:\Program Files\Common Files\VST3\Umberfield Audio`, the app to
  `C:\Program Files\Umberfield Audio`, with a Desktop shortcut if you want one.
  A copy from before the Umberfield Audio folder is removed. The bare VST3 is in the download too.
- **TheWyde-Mac** (from *Build Mac*): open `TheWyde-Mac.pkg`, for Intel and Apple Silicon, macOS 11 or later. It installs the VST3, the Audio
  Unit (Logic, GarageBand), and the app in *Applications / Umberfield Audio* with a Desktop shortcut if you want one. It is not signed with an Apple developer account, so the first time macOS
  blocks it: open *System Settings > Privacy & Security* and click *Open Anyway*.
- **TheWyde-Linux** (from *Build*): unpack `TheWyde-Linux.tar.gz` and run `./install.sh`. The VST3 goes to `~/.vst3/Umberfield Audio`, the app to
  the applications menu, with a Desktop shortcut if you want one.
  `./install.sh --uninstall` removes it. Built on Ubuntu 24.04 (needs glibc 2.39 or later).

## Bookends

The strip along the bottom puts the two amplifiers of Umberto's hand-built pedal around the whole plugin: a MOSFET booster with a
fixed 5k resistor in front and a Fetzer Valve JFET stage behind, with a volume knob ahead of the JFET. It is off by default and then a plain wire, so songs
saved before it sound the same. **Volume** at 0 dB is as loud as without Bookends; higher is louder and warmer. Switched on, the
two stages add about one sample of delay (0.02 ms), which is not reported to the host. Factory presets leave the strip as it is.
