# Audio of the clips

Every scene is a PMP video with one AAC track, 44100 Hz stereo. The clips of
the five episodes and of the menu came from different masters and their
loudness was all over the place: the story went from -40.8 to -10.3 LUFS, so
a scene quiet enough to be inaudible at one setting was followed by one that
blasted. The clips of the story now sit at one level.

The player cannot fix this on its side: `volume_boost` is always 0 and
`PMP.setVolume` stops at 100 (32768), so the level has to be in the file.

## The level of the story

The target is **-25.7 LUFS**, the median of the story clips as they were, so
the game keeps the level it had and only the spread goes away.

A clip within **3 dB** of the target plays exactly as it is. A clip further
away was re-encoded once with a constant gain

```
gain = min(-25.7 - I, -1 - true_peak)
```

so it lands on the target and never clips. Nothing is limited, compressed,
normalized dynamically or equalized: it is one multiplication, and the
spectrum keeps its shape (checked per octave band, flat within ±0.2 dB from
60 Hz to 16 kHz) while the loudness range stays the same. 260 of the 840
story clips moved; the other 580 are byte for byte what they were. After it
the story spans -28.7 to -22.7 LUFS.

The menu music and the credits roll are a different context and stay as they
are, at about -14.5 LUFS: they are consistent among themselves.

## Timing: the encoder priming

An AAC encoder puts 1024 samples (23.2 ms) of priming silence at the start of
its output, and the container has no way to say so. Measured against the mp4
a clip was cut from, the PMPs already carry that one frame; a second pass
would add another and drift the sound away from the picture. So every
re-encode drops the first 1024 samples of the decoded audio before the
encoder sees it (`--audio-trim-samples 1024`), which puts the new audio exactly
where the old audio was.

## Measuring a clip

ffmpeg's PMP demuxer cannot be used for this: it prints `AAC not yet correctly
supported` and drops the audio of some files entirely. `work/audio_norm/measure_raw.py`
takes the raw frames out of the packets, wraps them in ADTS, and has ffmpeg
measure them with `ebur128=peak=true`; it prints the integrated loudness, the
loudness range, the true peak, the duration and the frame count. The table of
all 859 files is `work/audio_norm/loudness_raw.tsv`.

## Adding or replacing a clip

Measure it, and if it is more than 3 dB away from -25.7 LUFS:

```bash
python3 work/audio_norm/pmpcli_gain.py compress \
    assets/video/episode2/new_clip.pmp assets/video/episode2/new_clip.pmp \
    --stream audio --audio-bitrate 96 --audio-trim-samples 1024 \
    --audio-gain <gain in dB>
```

`--stream audio` copies every video packet untouched and only re-encodes the
audio; 96 kbps keeps the second generation 27-33 dB below the signal, while
64 kbps would fall to 15-20 dB. `work/audio_norm/pmpcli_gain.py` is `pmp-cli`
with the two extra options (`--audio-gain`, `--audio-trim-samples`).
`work/audio_norm/validate.py` compares a rewritten file with its original: the
header, the index, every video packet, every first and last delay and the
number of audio frames of every packet must be identical, the muxer's delay
invariant must hold, and `psp_warnings` must stay empty.
