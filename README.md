# BloodshotWalk

Make short 3D films from **your own photo, numbers or music**, on your Mac, with [Bloodshot](https://github.com/anomalyco/bloodshot).
Each film is one text file of code. There is no 3D program to learn.

**Watch on YouTube:**

- [Break your own photo](https://youtu.be/psUooRJYHuM) (72 seconds) · [the Short](https://youtu.be/ry_oRIOcr6g)
- [Turn two numbers into marbles](https://youtu.be/3BlskNBpf9M) (73 seconds) · [Short 1](https://youtu.be/w8NYul8_FF8) · [Short 2](https://youtu.be/boErmBdpb6U)
- [Let a tune push the dominoes](https://youtu.be/e52IXraYRAo) (75 seconds) · [the Short](https://youtu.be/pmO5iotADHc)
- [Same film, new look](https://youtu.be/Th7VTUyj7fE) (73 seconds) · [the Short](https://youtu.be/6iw09iKlfbQ)

Or watch them in order: [all four videos](https://www.youtube.com/playlist?list=PLCcbslSI9lfA) · [all five Shorts](https://www.youtube.com/playlist?list=PLbqozINbWBsQ)

![A photo printed on a tile, shattering; two boxes of marbles; a row of falling dominoes](images/films.jpg)

| Film | What it does | Render time on my Mac |
|---|---|---|
| [`photo_break`](#break-your-own-photo) | Your photo, on a ceramic tile, falls and shatters | About 1 minute |
| [`number_jars`](#turn-two-numbers-into-marbles) | Two numbers become marbles poured into glass boxes | About 1 and a half minutes |
| [`tune_fall`](#let-a-tune-push-the-dominoes) | Dominoes fall exactly on the notes of a tune | Under 2 minutes |

The times are for 1920x1080 at 30 frames a second on a MacBook Pro with an M5 chip and 24 GB of memory.

## Set up once

You need a Mac with Apple silicon, macOS 15 or later, and about 1 GB of free disk space. I have only tried this on my own Mac.
Open Terminal and type every command there.

```sh
xcode-select --install        # Apple's compiler tools; skip it if it says they are installed
git clone https://github.com/rkumar-bengaluru/BloodshotWalk
cd BloodshotWalk
scripts/setup.sh
```

The last line downloads Bloodshot v0.1.1 and its compiler into the `bloodshot` folder. It took about 2 minutes here. Bloodshot is
new and changes quickly, so these films stay on that version.

Then make the first film:

```sh
scripts/film.sh photo_break
open out/photo_break.mp4
```

Building a film for the first time takes about 30 seconds more.

## Break your own photo

```sh
scripts/film.sh photo_break --set photo=/path/to/my-photo.jpg
```

JPG, PNG, WebP and HEIC work, in any shape. A bold subject on a plain, light background breaks best. In Terminal you can drag the file
in after `photo=` to fill in its path. If the path has spaces, put quotes round it: `--set "photo=/path/to/my photo.jpg"`.

## Turn two numbers into marbles

Make a file `my.csv` with a header and two rows. The second word of the header is written under each number:

```
fruit,sold this week
Apples,240
Mangoes,85
```

```sh
scripts/film.sh number_jars --set data=my.csv
```

Use whole numbers, without commas inside them. The film works out how many each marble stands for and writes it at the top. A number
too small for one marble gives an empty box.

The sample is my own YouTube channel on 28 December 2026: my best Short, and the median of my 131 public Shorts since 19 November.

## Let a tune push the dominoes

```sh
afconvert my-song.mp3 my-song.wav -f WAVE -d LEI16
scripts/film.sh tune_fall --set tune=my-song.wav --set notes=auto
```

The first line turns a song into a WAV file. With `notes=auto` the film listens for eight clear hits spread over the start of the
song. To choose them yourself, write eight times in seconds in a text file, one a line, as in
[`samples/notes.txt`](samples/notes.txt), and use `--set notes=my-notes.txt`. The film stops soon after the last domino.

If you publish the film, use music you have the right to use.

## Same film, new look

Change one setting and render again. Everything else stays the same.

```sh
scripts/film.sh photo_break --set gravity=5      # falls apart in slow motion
scripts/film.sh photo_break --set light=6        # the main light from the right
scripts/film.sh photo_break --set gloss=1        # a shinier glaze
scripts/film.sh photo_break --set pieces=5       # fewer, bigger pieces
scripts/film.sh photo_break --params             # every setting and its limits
```

Each run replaces `out/photo_break.mp4`, so rename the ones you want to keep.

## A closer look

Each film has a second camera:

```sh
scripts/film.sh photo_break --set shot=close     # the landing, near and six times slower
scripts/film.sh number_jars --set shot=close     # only the second box, at half speed
scripts/film.sh tune_fall --set shot=close       # near the last four dominoes
```

## For phones

Every film can also be made tall, 1080x1920, with its own camera so nothing is cut off at the sides:

```sh
scripts/film.sh photo_break --set shape=tall
```

## Quicker tries, and a finer picture

```sh
scripts/film.sh photo_break --still out/try.png --at 1.1s     # one picture, in seconds
BLOODSHOT_SPP=48 scripts/film.sh photo_break                  # cleaner and about three times slower
scripts/film.sh photo_break --fps 60                          # smoother, twice the frames
```

To change more than the settings, open the film in `films/`: colours, camera, text and sound are all there in plain sight.

## If something goes wrong

| You see | Do this |
|---|---|
| `Run scripts/setup.sh first` | The setup didn't finish. Run it again |
| `./bloodshot is not at v0.1.1` | Move the `bloodshot` folder away and run `scripts/setup.sh` again |
| `the film needs 8 notes` | The song has too few clear hits. Write the times yourself |
| `failed to read audio file` | It isn't a WAV file. Use the `afconvert` line above |

## Credits

- [Bloodshot](https://github.com/anomalyco/bloodshot) by Anomaly, MIT licence: see [THIRD-PARTY.md](THIRD-PARTY.md).
- `samples/photo.jpg` is AI-generated, made with Meta AI.
- `samples/tune.wav`: music made with ACE Music V1 Flash.
- The films and scripts here are under the [Apache 2.0 licence](LICENSE).
