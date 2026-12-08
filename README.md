# cava-plus

A fancier, beat-reactive music visualizer for the Linux terminal, built on top of
[cava](https://github.com/karlstav/cava). cava does the audio analysis; cava-plus draws
everything and adds:

- **13 modes:** bars (with falling peak caps), mirror, wave (with fading trails),
  radial (spinning circle that pulses with the bass), tunnel (rings flying out of the
  centre), ridges ("Unknown Pleasures" style spectrum history), galaxy (a spiral that spins
  with the music), fireworks (rockets launch on the beat and burst into falling sparks),
  kaleido (a 12-petal kaleidoscope with a counter-rotating inner layer), helix (a twisting
  DNA strand whose rungs flash on the beat), lissajous (an oscilloscope figure shaped by
  bass and treble), heart (a big heart with the spectrum around its outline and a small
  heart in the middle that beats with the kick drum), and **auto-cycle**, which switches to the next mode on a beat every ~15 s
- **Smooth 60 fps motion:** the bars ease up and down instead of jumping between frames
- **Now playing:** title, artist, album, a progress bar and play state. It works with **Spotify, Brave/Chrome/Firefox (YouTube etc.), VLC** and any MPRIS player
  - three styles: a full box, a minimal one-line ticker that glides right → left, or off
  - automatically follows whichever player is actually playing
- **Synced lyrics:** Spotify-style lyrics floating over the visualizer, shown at startup. The
  line being sung is drawn in big letters that **fill with colour as it's sung** (karaoke style)
  and **pulse on the beat**. Sung lines fade, upcoming lines are in the song's colour, and the
  view scrolls with the song. Instrumental breaks show `● ● ●` dots that fill up. Press `l`
  for a karaoke strip at the bottom, and again to hide lyrics.
- **Song colours:** with Spotify lyrics, every song gets the colour Spotify uses behind its
  lyrics. Upcoming lines and some hearts use it, and the **song** theme colours the whole
  visualizer with it. It glides smoothly from song to song.
- **Hearts, notes & sparkles:** colourful hearts ♥ and music notes ♪ ♫ float up and stars ✦
  twinkle in the background, with a little flurry on every beat (`v` to toggle)
- **Love mode:** when a lyric line is about love (*dil, pyaar, ishq, mohabbat, love, jaan…*),
  a shower of hearts bursts out
- **Weather:** snow ❅ in winter, flower petals ✿ in spring, rain in the monsoon and leaves ❦ in
  autumn, picked by the month. Press `w` to choose one yourself or turn it off.
- **Remembers your settings:** mode, theme, weather and every on/off choice are kept for next
  time in `~/.config/cava-plus/settings.json`
- **Media keys:** play/pause, next, previous
- **Beat effects:** particle bursts on kick drums, a warp starfield that speeds up with the
  music, and optional stick-figure dancers
- **11 colour themes:** neon, synthwave, ocean, fire, aurora, sunset, ice, candy, toxic, an
  animated rainbow, and **song** (the playing song's colour from Spotify), plus a **theme auto-cycle** that changes theme on the beat. Auto changes
  crossfade smoothly; pressing `t` switches almost instantly.

## Screenshots

**Synced lyrics:** the sung line in big letters, filling with colour as it's sung, with
hearts, music notes and winter snow in the background (bars mode, *song* theme)

![Lyrics view](screenshots/lyrics.png)

**Heart mode:** the spectrum around a big heart, with a small heart that beats on the kick
drum, flower petals, and the karaoke strip (`l`) at the bottom

![Heart mode](screenshots/heart-mode.png)

**Karaoke strip** over the galaxy mode, with the one-line song ticker (`x`) at the top

![Karaoke strip with galaxy mode](screenshots/karaoke-galaxy.png)

**Radial mode** with monsoon rain and the *ocean* theme

![Radial mode with rain](screenshots/radial-rain.png)

<sub>The screenshots use made-up demo lyrics and a simulated song.</sub>

Your normal `cava` and its config are not touched. cava-plus uses its own config in
`~/.cache/cava-plus/` and keeps your settings in `~/.config/cava-plus/`.

---

## Requirements

| Need | Why |
|---|---|
| Linux with PulseAudio or PipeWire | audio capture |
| `cava` | audio analysis |
| `playerctl` | song info and media keys |
| Python 3.8+ | runs the script (standard library only, no pip packages) |
| A **true-colour** terminal: kitty, Alacritty, WezTerm, GNOME Terminal, Konsole, foot… | gradients |
| A font with Unicode block and Braille characters (almost all modern fonts) | bars and wave/radial modes |

## Install

```bash
unzip cava-plus.zip
cd cava-plus
./install.sh
```

The installer:
1. checks for `python3`, `cava` and `playerctl`, and offers to install any that are missing
   (apt / dnf / pacman / zypper, which asks for your sudo password)
2. copies `cava-plus` to `~/.local/bin/`
3. tells you if `~/.local/bin` is missing from your PATH, and what line to add

Manual install, if you'd rather skip the script:

```bash
sudo apt install cava playerctl          # or your distro's equivalent
install -m 755 cava-plus ~/.local/bin/
```

## Run

```bash
cava-plus
```

Start some music first (Spotify, a YouTube tab, VLC…). Press `h` inside the app to see the keys.

## Keys

| Key | Action |
|---|---|
| `p` / `space` | play / pause |
| `d` / `n` | next song |
| `a` / `b` | previous song |
| `x` | song info: **full box → minimal ticker → off** |
| `m` / `→` / `←` | change mode (last one = auto-cycle) |
| `t` | change colour theme (last one = auto-cycle on the beat) |
| `o` | choose player: auto-follow (default), or lock to Spotify / Brave / … |
| `l` | lyrics: **full view → karaoke line → off** |
| `[` / `]` | lyrics are late / early: shift them by 0.25 s |
| `z` | big lyrics on / off (the sung line in large block letters) |
| `r` | Hindi / Punjabi / Bengali / Gujarati lyrics: Latin letters (default) / original script |
| `f` | particles on/off |
| `s` | starfield on/off |
| `g` | dancers on/off |
| `v` | floating hearts, notes & twinkling stars on/off (also turns love mode off) |
| `w` | weather: auto (by season) → snow → petals → rain → leaves → off |
| `+` / `-` | more / less sensitive |
| `h` | help |
| `q` / `Esc` | quit |

On a small terminal (under 50×16), the full song box automatically becomes the one-line ticker.

## Lyrics

The line being sung is drawn in **big block letters**. A terminal can't change its font size
for part of the screen, so cava-plus draws the letters with `▀ ▄ █` blocks. This works for
English and other Latin-script lyrics. Lines in other scripts, such as Hindi or Japanese, stay
normal size. Press `z` to turn big text off.

Spotify gives Hindi, Punjabi, Bengali and Gujarati lyrics in their own script. Terminals like
GNOME Terminal and Terminator can't draw those scripts properly, so cava-plus spells them out in
Latin letters by default ("dil jhoom jaae"), and then they get big letters too. The spelling is
automatic and not perfect. Press `r` to see the original script.

### Lyrics from Spotify (optional)

cava-plus can show the same lyrics the Spotify app shows. To set it up, give cava-plus your
Spotify login cookie:

1. Open <https://open.spotify.com> in your browser and make sure you're logged in.
2. Press `F12`, open **Application** (Chrome/Brave/Chromium) or **Storage** (Firefox), then
   **Cookies → https://open.spotify.com**, and copy the **value** of `sp_dc`.
3. Save it in a file only you can read:
   ```bash
   mkdir -p ~/.config/cava-plus
   nano ~/.config/cava-plus/sp_dc        # paste the value, save
   chmod 600 ~/.config/cava-plus/sp_dc
   ```
   You can also set it as an environment variable: `CAVA_PLUS_SP_DC=<value> cava-plus`.

Read this before you set it up:
- This uses Spotify's **private** web-player API. It's unofficial and against Spotify's terms of
  use, so there is a small risk to your account. Spotify can also break it at any time.
- `sp_dc` gives **full access to your Spotify account**. Don't share it or commit it anywhere.
  Logging out of Spotify in the browser makes the cookie invalid.
- To get a login token, cava-plus needs a code that changes every few months. It downloads the
  current code from the public [spot-secrets-go](https://github.com/xyloflake/spot-secrets-go) list.
- With the Spotify desktop app, cava-plus knows the exact track. With the web player it finds the
  track through the web player's own internal search. Spotify's public search refuses web-player
  logins. If Spotify changes that internal search, cava-plus reads the new version from the web
  player's script automatically.
- If Spotify fails (expired cookie, rate limit, outdated secret), cava-plus falls back to
  lrclib.net and shows the reason at the bottom of the lyrics.

### Where lyrics come from

If Spotify isn't set up or has no lyrics for a song, lyrics come from [LRCLIB](https://lrclib.net),
a free, open lyrics database with timed (synced) lyrics. It needs no account or API key. When the song changes, cava-plus sends the artist,
title, album and length to lrclib.net. Results are cached in `~/.cache/cava-plus/lyrics/`, so a
song is only looked up once.

- Lyrics are shown by default. To start with them hidden: `CAVA_PLUS_LYRICS=off cava-plus`
  (or `=line` to start with the karaoke strip)
- Your own lyric files take priority: put `Artist - Title.lrc` or `Title.lrc` in `~/.lyrics/`.
  `.lrc` files with timestamps scroll in sync. A plain `.txt` file scrolls along with the song.
- For YouTube in a browser, the title usually looks like "Artist - Song (Official Video)".
  cava-plus strips the extra words and tries both halves of the title.
- If the song isn't in LRCLIB you'll see *no lyrics found*. If LRCLIB only has unsynced text,
  it scrolls with the song and is marked *not synced*.

## Troubleshooting

**Lyrics say "lrclib.net is blocked by this network".** A firewall on your network is
intercepting the HTTPS connection (common on office networks). Try at home or on a hotspot, or ask
your IT team to allow lrclib.net. You can also drop `.lrc` files into `~/.lyrics/`.

**The bars don't move.**
- Make sure audio is actually playing and isn't muted.
- On PipeWire-only systems, try: `CAVA_PLUS_INPUT=pipewire cava-plus`
- To pick a specific source, run `pactl list short sources`, then
  `CAVA_PLUS_SOURCE=<name>.monitor cava-plus`
- Check that plain `cava` works. If it doesn't, the problem is cava/audio, not cava-plus.

**It says "Nothing playing", or shows the wrong song.**
- Run `playerctl -l`. Your player must appear in that list.
- Spotify: use the desktop app (snap, flatpak or deb). It has to be open.
- Browsers: media keys/MPRIS must be on (it is by default in Chrome, Brave, Firefox).
- Press `o` to lock to a specific player.

**Colours look wrong or blocky.** Your terminal probably lacks true-colour support. Use
kitty, Alacritty, WezTerm or GNOME Terminal.

**Odd symbols / boxes in the dot-drawn modes** (wave, radial, tunnel, ridges, galaxy, fireworks, kaleido, helix, lissajous). Your font lacks Braille characters.
Use a common font such as DejaVu Sans Mono, JetBrains Mono, or a Nerd Font.

**Choppy on a huge terminal.** Lower `FPS = 60` near the top of `~/.local/bin/cava-plus`
(e.g. to 45), or make the window smaller.

## Uninstall

```bash
./install.sh --uninstall
```

This removes `~/.local/bin/cava-plus` and `~/.cache/cava-plus/`. cava and playerctl stay installed.

## Customising

Your choices (mode, theme, weather, toggles, lyrics style) are saved automatically in
`~/.config/cava-plus/settings.json`. Delete that file to go back to the defaults.

Everything else is in the single file `~/.local/bin/cava-plus`:
- **Themes:** the `THEMES` dictionary near the top (lists of hex colours from bottom to top)
- **Frame rate:** `FPS`
- **Mode auto-cycle timing:** `AUTO_MIN` / `AUTO_MAX`
- **Theme auto-cycle timing and crossfade:** `THEME_MIN` / `THEME_MAX` / `FADE` (auto) / `FADE_KEY` (manual `t`)
- **Ticker:** the hold time and glide speed are in `draw_ticker()`
