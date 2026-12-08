# cava-plus

A music visualizer for your Linux terminal, with synced lyrics that fill in as the song plays.

![cava-plus showing synced lyrics](screenshots/lyrics.png)

## Quick start

```bash
git clone https://github.com/Meenuth047/Cava-plus-lyrics.git
cd Cava-plus-lyrics
./install.sh
```

Then play some music (Spotify, YouTube in a browser, VLC…) and run:

```bash
cava-plus
```

Press `h` to see the keys and `q` to quit.

**You need:** Linux with PulseAudio or PipeWire, Python 3.8+, `cava` and `playerctl`. The
installer offers to install `cava` and `playerctl` if they're missing. Use a terminal with true
colour, such as GNOME Terminal, Terminator, Konsole, kitty or Alacritty.

## What it does

- **22 visual modes:** bars, mirror, wave, radial, tunnel, ridges, galaxy, fireworks, kaleido,
  helix, lissajous, heart, butterfly, flower, moon, saturn, peacock, lotus, speaker, infinity,
  ocean and jellyfish, plus auto-cycle
- **Synced lyrics:** the line being sung is shown in big letters and fills with colour as it's
  sung
- **Now playing:** song title, artist and a progress bar, from any player
- **Effects:** hearts, music notes, sparkles and seasonal weather (snow, petals, rain, leaves)
- **11 colour themes,** including one that takes its colour from the current song
- **Remembers your settings** between runs

## Keys

| Key | Action |
|---|---|
| `space` / `p` | play / pause |
| `n` / `b` | next / previous song |
| `m` / `←` `→` | change visual mode |
| `t` | change colour theme |
| `l` | lyrics: full view → karaoke strip → off |
| `[` / `]` | lyrics too late / too early |
| `z` | big lyrics on / off |
| `r` | Hindi / Punjabi lyrics: Latin letters / original script |
| `x` | song info: box → one line → off |
| `v` | hearts and sparkles on / off |
| `w` | weather: auto → snow → petals → rain → leaves → off |
| `f` `s` `g` | particles, starfield, dancers on / off |
| `o` | choose which player to follow |
| `+` / `-` | more / less sensitive |
| `h` / `q` | help / quit |

## Lyrics

Lyrics come from [LRCLIB](https://lrclib.net), a free lyrics site, so they work without any setup.
You can also put your own `Artist - Title.lrc` files in `~/.lyrics/`.

### Optional: lyrics from Spotify

To get the same lyrics the Spotify app shows:

1. Open <https://open.spotify.com> in your browser and log in.
2. Press `F12` → **Application** → **Cookies** → `https://open.spotify.com`, and copy the value of
   `sp_dc`.
3. Save it:
   ```bash
   mkdir -p ~/.config/cava-plus
   nano ~/.config/cava-plus/sp_dc          # paste the value and save
   chmod 600 ~/.config/cava-plus/sp_dc
   ```

> **Note:** this uses Spotify's unofficial web-player API, which is against Spotify's terms and
> may stop working at any time. The `sp_dc` cookie gives full access to your Spotify account, so
> never share it. If Spotify fails, cava-plus falls back to LRCLIB.

## More screenshots

| Heart mode | Karaoke strip | Radial with rain |
|---|---|---|
| ![Heart mode](screenshots/heart-mode.png) | ![Karaoke strip](screenshots/karaoke-galaxy.png) | ![Radial mode with rain](screenshots/radial-rain.png) |
| **Jellyfish** | **Peacock** | **Saturn** |
| ![Jellyfish mode](screenshots/jellyfish.png) | ![Peacock mode](screenshots/peacock.png) | ![Saturn mode](screenshots/saturn.png) |

<sub>The screenshots use made-up demo lyrics.</sub>

## Troubleshooting

- **The bars don't move:** check that plain `cava` works. On PipeWire, try
  `CAVA_PLUS_INPUT=pipewire cava-plus`.
- **"Nothing playing":** run `playerctl -l`. Your player must be in the list.
- **No lyrics, or "blocked by this network":** some office networks block lyrics sites. Try
  another network.
- **Boxes instead of dots:** use a font with Braille characters, such as DejaVu Sans Mono.

## Uninstall

```bash
./install.sh --uninstall
```

## Credits

- Built on top of [cava](https://github.com/karlstav/cava) by Karl Stavestrand, which does all
  the audio analysis
- Lyrics from [LRCLIB](https://lrclib.net) and, optionally, Spotify (Musixmatch)
- Spotify login code list from [spot-secrets-go](https://github.com/xyloflake/spot-secrets-go)
- Song info and media keys through [playerctl](https://github.com/altdesktop/playerctl)
- Big lyric letters drawn with the public-domain X11 "misc-fixed" bitmap fonts
