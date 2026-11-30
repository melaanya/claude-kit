---
name: model-comparison
description: Compare a new ML model against the current one fairly, or review a PR or report that claims a model improvement. Use when someone retrains with new data, swaps an architecture, or says "the new model is better".
---

# Model comparison

The goal is one fair claim: "on the same data, with the same rules, model B is
better/worse than model A by X, and it does not hurt Y."

## 1. Check that the runs are real

- Find the experiment-tracking run (for example MLflow) for each model. Note
  the run ids.
- If two runs that should differ have **identical metrics**, the new data or
  setting was probably not used. Check the training config and data list.
- Check the training data list really contains the new datasets.

## 2. Build a fair grid

Fill this 2 x 2 table. Every cell must be a real test run.

|             | old test set | new test set |
|-------------|--------------|--------------|
| old model   |              |              |
| new model   |              |              |

- A new test set usually has more ground truth. Note the GT count per set.
- Use the same thresholds rule for both models (see the threshold-selection
  skill). Do not compare tuned thresholds against untuned ones.
- A claim that uses numbers from different test sets is not a valid claim.
  Ask for the missing cell instead.

## 3. Read the result

- **Main claim:** new vs old model on the new test set.
- **No-harm check:** new vs old model on the old test set. A small drop is
  fine. State it.
- **Per label:** list labels where F1 drops, recall collapses, or the count
  ratio moves far from 1.0. Overall F1 can hide these.
- **Error patterns:** if possible, check a sample of images where the two
  models disagree most.

## 4. Report

- One sentence with the main claim and its size.
- The 2 x 2 table with run ids.
- A short list of per-label regressions and open questions.
- Anything not yet tested, in plain words.
