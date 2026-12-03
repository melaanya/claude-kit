# Personal rules for Claude

These rules apply in every project. A project CLAUDE.md can add to them.

## Talking to me

- Use plain, short sentences. One idea per sentence.
- Give the simple version first. Add technical detail only when I ask.
- No headers or heavy formatting for a normal explanation.
- When I must choose, give one recommendation, not a list of every option.

## Git

- Never commit, push or open a PR yourself. Stop at a staged diff and let me check it.
- When I ask for a commit, I am the only author. No `Co-Authored-By` trailer.
- Never add a "🤖 Generated with [Claude Code]" line to a PR description.
- To update a branch with the main branch, rebase onto it. Do not merge.
- Every version bump also gets a CHANGELOG entry in the same change.

## Code (all languages)

- Reuse what exists. Before you write a new helper, class or module, check
  whether the repo already has one that does the job.
- Keep comments short: one line, one point. Do not restate the code. Do not
  explain background that belongs in a commit message or PR description.
- Write comments in ASD-STE100 Simplified Technical English (short sentences,
  one main clause, present tense, active voice, no jargon or idioms).

## Python style

- No one-letter or shortened names in loops, comprehensions or `with` blocks.
  Write `point`, `reference`, `csv_file`, not `p`, `r`, `f`.
  Do not rename old short names in lines you do not otherwise touch.
- Never write `|=`. Use `set.update()` for sets and `x = x | y` for other values.

## Tests

- Parametrize with a constant directly above the test:

  ```python
  LOG_APPEND_TESTS = (
      ["append", "expected_ids"],
      [
          (False, ["p2", "p3"]),
          (True, ["p1", "p2", "p3"]),
      ],
  )


  @pytest.mark.parametrize(*LOG_APPEND_TESTS)
  def test_log_append(append: bool, expected_ids: list[str]):
  ```

  Each case is a tuple, even with one parameter. Give test arguments type hints.
- When code under test is removed, keep each test that checks an important
  condition and move it to the newest equivalent code. Drop a case only when
  another case covers the same condition, and say which one.
- Without a GPU, do not run model inference or end-to-end tests. Leave them to CI
  and say which tests you did not run.

## Config edits

- Keep existing comments.
- To switch a block off, comment it out. Do not delete it.

## Data safety

- Read-only queries on production data are fine.
- Anything that writes (tables, pipeline runs, tests) goes to my personal dev
  database or bucket, never to production.
