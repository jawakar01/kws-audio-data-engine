# KWS audio data engine

Builds a keyword-spotting dataset: `tts_pipeline/` makes the clips, `noise_pipeline/` adds noise.

`pytest` runs the tests. Format with `black -l 100 *.py tts_pipeline noise_pipeline`.

## Writing

- README and docs: no emojis in headings, no "Key Features" marketing, no "it's not just X, it's Y".
- Use the standard technical term in code, comments, docs and commits: mock, timeout, emulator, fixture.
- Comments say why, never what the code does.
- Commits: short, lowercase, imperative. `fix token refresh bug`, not `feat(auth): enhance JWT lifecycle resilience`.
- When rewriting the README, ask for a few paragraphs the owner wrote and match that voice.

## Accuracy

- Say what was tested and how. Don't claim a check that didn't happen.
- Take dataset numbers in the README from `dataset/final_train/train_catalog.csv`.
- Don't run `download_and_organize_dataset.py`: it empties `dataset_catalog.csv`.
