# Search with a tag per business

Source material for the website. Measured 2026-12-01 against the live search index. Every figure
uses the settings of release 40 and the right agent as judged unless a row says "as marked".
Nothing is modelled.

## What was tested

The fifty business areas catalog holds 1,000 agents: 50 unrelated kinds of organization with 20
agents each. Each agent was given its business as its tag, so the catalog had 50 tags of 20
agents. Each of the 10,000 questions was then asked of the live search service, searching only the
tag of the business it was written for, the way each business's own app would search.

The same 10,000 questions without tags are the comparison. Answers that differ from the answer key
were judged blind, the same way as every other figure. No question was left without a verdict.

## Results

| | Without tags | One tag per business |
|---|---|---|
| Right agent first, as marked | 85.5% | 97.8% |
| Right agent first, as judged | 89.3% | 98.1% |
| Right agent returned (recall) | 95.7% | 99.8% |
| One / two / three agents returned | 59.5% / 12.7% / 27.8% | 87.5% / 7.7% / 4.8% |
| A single result is wrong, of all questions | 0.4% | 0.1% |
| A single result is wrong, of the times one is returned | 0.7% | 0.1% |
| No agent returned | 0.0% | 0.0% |

- **A tag per business nearly removes the errors.** Right agent first rises from 89.3% to 98.1%,
  and the right agent is returned for 99.8% of questions.
- **Search is far more often sure of one answer.** It returns a single agent for 87.5% of
  questions instead of 59.5%, and that single agent is wrong 1 time in 1,000.
- **An earlier estimate understated this.** It came from filtering answers already saved without
  tags (right agent first 85.5% to 94.7%, as marked). A real search within a tag does better.
- **Not tested:** questions unrelated to any business. The run without tags has none to compare
  against.
- **The trade-off:** a user who searches one tag cannot find the agents of another.

The test script is in the server repository: `docs/searchtests/harness/wide1000_tags.py`.
