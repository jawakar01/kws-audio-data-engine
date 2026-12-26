# KWS audio data engine

Python scripts that build a training dataset for a keyword-spotting (KWS) model. The keyword is "Hey Nexus". They make synthetic speech clips with [edge-tts](https://github.com/rany2/edge-tts), mix noise into them, and write a catalogue of the result.

```
words_config.json
      |
tts_pipeline/      synthetic clips: 12 voices, 5 speeds, 5 pitches, 3 volumes
      |
dataset/synthetic/
      |
noise_pipeline/    four versions of each clip: clean, 15 dB, 10 dB and 5 dB SNR
      |
dataset/final_train/
```

## What is in the dataset

The repo includes the audio, so a clone is large. `dataset/final_train/train_catalog.csv` lists 4,404 clips, which are 1,101 source clips in four versions each:

| Category | Clips |
| :--- | ---: |
| Keyword | 2,392 |
| Similar-sounding words | 1,008 |
| Other words and phrases | 1,004 |

Of the 1,101 source clips, 1,099 are synthetic. The other two are filed under speaker names. No model has been trained or measured in this repo, so there is no evidence yet of how well the dataset works for real voices.

## Install

```bash
python -m venv .venv
.\.venv\Scripts\activate
pip install -r requirements.txt
```

## 1. Make the synthetic clips

```bash
# Show the plan without creating anything
python -m tts_pipeline.generate_synthetic_data --dry-run

python -m tts_pipeline.generate_synthetic_data --trigger-count 500 --rhyme-count 250 --negative-count 250
```

This needs an internet connection, because edge-tts uses Microsoft's online voices. The voices are Indian English, Hindi, US, UK, Australian and Canadian, listed in `tts_pipeline/voices_config.py`.

Every clip is 1 second of 16 kHz mono WAV with the speech in the middle. Speech longer than 1 second loses its start and end.

## 2. Make the noise files

```bash
python -m noise_pipeline.download_noise_banks
```

Despite the name, this downloads nothing. It generates a fan hum, hand claps, door knocks, white noise and a "room chatter" file made of steady tones, hiss and keyboard-like clicks. None of them are recordings.

## 3. Mix and package

```bash
python -m noise_pipeline.augment_dataset --dry-run
python -m noise_pipeline.augment_dataset
```

| Version | Noise | SNR |
| :--- | :--- | :--- |
| `_clean` | none | |
| `_fan_15db` | fan hum | 15 dB |
| `_chatter_10db` | room chatter | 10 dB |
| `_impulse_5db` | claps or knocks, picked at random | 5 dB |

The SNR is measured over the whole clip, including its silence. The clips go to `dataset/final_train/`, listed in `train_catalog.csv` and in the `final_train_catalog` table of `metadata.db`.

## Known problems

- `word_spoken` in `train_catalog.csv` holds only the first word of a phrase, so "Hey Nexus" is listed as `hey`. Use `category` for labels.
- 28 of the keyword clips say "suraksha", an earlier keyword.
- Each 5 dB clip gets a random second of a 10-second noise file, and fewer than half of those seconds contain a clap or knock. The rest get only the hiss between them.
- Running step 3 again adds rows to `final_train_catalog` without removing the old ones. The CSV is rewritten each time, so trust the CSV.
- `download_and_organize_dataset.py` doesn't download anything yet. Running it replaces `dataset_catalog.csv` with an empty file that has only a header.

## Tests

```bash
pytest -v
```

They check the 1-second format, the fan and clap generators, and that a mixed clip has the SNR it was asked for. They don't contact edge-tts or run the full pipelines.

## Files

| Path | What it is |
| :--- | :--- |
| `words_config.json` | the keyword, similar words and other words |
| `tts_pipeline/` | synthetic clips |
| `noise_pipeline/` | noise files, mixing and packaging |
| `generate_synthetic_data.py`, `download_noise_banks.py`, `augment_dataset.py` | shortcuts for the three steps |
| `dataset/` | the audio and the training catalogue |
| `dataset_catalog.csv`, `metadata.db` | catalogue of the source clips |
