---
name: count-gap-analysis
description: Explain why model counts (fruit, clusters, objects) differ from field ground-truth counts. Use when scan or image counts are lower or higher than hand counts, or when counts change between years, scans, or model versions.
---

# Count gap analysis

The goal is to split the gap between model count and ground truth into named
parts, each with evidence.

## 1. Make sure the pairing is right

Most surprising gaps come from bad matching, not from the model.

- Confirm the ground-truth day. Find the original source (sheet, form,
  message), not a later summary.
- Match each ground-truth unit (row, plot, block) to scan data by location
  (GPS), not only by name. Names in plans and databases often differ.
- Prefer scans close in time to the ground-truth day. Note the gap in days.
- Check for partial passes. A row covered by two short passes can look like a
  huge undercount.

## 2. Measure the noise floor

- Find repeat scans of the same unit. Their spread is the noise floor.
- A gap smaller than the noise floor needs no explanation.

## 3. Split the gap

Build one table per unit with these columns:

| Unit | Gap % | Definition | Visible misses | Rest |
|------|-------|------------|----------------|------|

- **Definition:** the counters and the model count different things. Example:
  counters count a big shoulder as a second cluster. Estimate its share, and
  say how good the estimate is.
- **Visible misses:** check a sample of images by eye. Estimate the objects
  per image the model misses. Convert this to % of count.
- **Rest:** Gap - Definition - Visible misses. A large Rest needs a capture
  check (step 4).

Recompute the arithmetic yourself. Check that each row adds up.

## 4. Check capture conditions

For units with a large Rest, compare with the good units:

- camera distance to the plants
- driving speed, and motion blur = speed x exposure time
- brightness and contrast
- camera aim and tilt
- data the model never saw in training (new site, new season)

Within one scan, check the count per meter against distance or speed. This
gives a slope that does not depend on the crop size.

## 5. Compare across years only with matched timing

- Match scans by days from the ground-truth day, not by calendar date.
- If the counting rule changed between years, adjust one year to the other
  rule before you compare. Show raw and adjusted values.

## Report

- The table from step 3.
- One line per unit with a large Rest and its most likely cause.
- What is still unknown, and the next test that would settle it.
