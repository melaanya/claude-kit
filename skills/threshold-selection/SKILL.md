---
name: threshold-selection
description: Pick score thresholds for a detection or classification model from a threshold grid search. Use when tuning confidence thresholds, choosing per-label cutoffs, or reviewing someone else's threshold choice.
---

# Threshold selection

## Rule

1. Choose the threshold with the highest F1.
2. If several thresholds have close F1, choose the one with the best
   precision/recall balance: the smallest |P - R|.
3. Do this per label when the model has more than one label and the config
   supports per-label thresholds.

"Close" has no fixed value. Default to within 0.005 F1. Always state the window
you used. Also say which picks would change with a wider window.

## Checks before you accept a result

- **Where was it tuned?** Thresholds tuned on the test set make the test score
  look better than it is. Prefer a validation set. If only the test set exists,
  say so in the result.
- **Did overall F1 drop?** Per-label picks can lower overall F1. Report overall
  F1 before and after.
- **Did a rare label collapse?** Look at recall per label. A label with very low
  recall after tuning (for example 0.07) is a red flag, even if F1 went up.
- **Count ratio.** Report predicted / ground-truth count per label as a side
  metric. Do not use it as the main reason for a pick.

## Output

A table per label with: threshold, precision, recall, F1, |P - R|, count ratio.
Mark the pick and the runner-up. End with one line that states the window.
