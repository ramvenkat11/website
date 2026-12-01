# Search with tags

Source material for the website. Measured 2026-12-01 against the live search index. Every figure
uses the settings of release 40 and the right agent as judged unless a row says "as marked".
Nothing is modelled.

## What was tested

Each agent in a catalog was given a tag, and every question was asked of the live search service,
searching only the tag of the agent it was written for, the way an app serving one part of the
catalog would search. The same questions without tags are the comparison. Answers that differ from
the answer key were judged blind, the same way as every other figure. No question was left without
a verdict.

- **Fifty business areas** (1,000 agents): one tag per business, so 50 tags of 20 agents. 10,000
  questions.
- **The general internet assistant** (10,000 agents), tested twice: one tag per area (25 tags of
  about 400 agents), then one tag per domain (500 tags of 20 agents). 29,959 questions each time.

## Fifty business areas, 1,000 agents

| | Without tags | One tag per business |
|---|---|---|
| Right agent first, as marked | 85.5% | 97.8% |
| Right agent first, as judged | 89.3% | 98.1% |
| Right agent returned (recall) | 95.7% | 99.8% |
| One / two / three agents returned | 59.5% / 12.7% / 27.8% | 87.5% / 7.7% / 4.8% |
| A single result is wrong, of all questions | 0.4% | 0.1% |
| A single result is wrong, of the times one is returned | 0.7% | 0.1% |
| No agent returned | 0.0% | 0.0% |

## The general internet assistant, 10,000 agents

| | Without tags | One tag per area (about 400 agents) | One tag per domain (20 agents) |
|---|---|---|---|
| Right agent first, as marked | 64.7% | 73.2% | 84.7% |
| Right agent first, as judged | 73.0% | 79.4% | 87.2% |
| Right agent returned (recall) | 88.2% | 92.8% | 96.5% |
| One / two / three agents returned | 32.7% / 13.2% / 54.1% | 41.1% / 14.8% / 43.9% | 58.9% / 15.3% / 25.5% |
| A single result is wrong, of all questions | 1.3% | 1.1% | 0.9% |
| A single result is wrong, of the times one is returned | 4.0% | 2.7% | 1.6% |
| No agent returned | 0.1% | 0.2% | 0.3% |

## What it means

- **A tag per business nearly removes the errors.** In the fifty-business catalog, right agent
  first rises from 89.3% to 98.1%, and the right agent is returned for 99.8% of questions.
- **The smaller and more distinct the tag, the bigger the gain.** At 10,000 agents, a tag per area
  of about 400 agents lifts right agent first from 73.0% to 79.4%. A tag per domain of 20 agents
  lifts it to 87.2%, and recall to 96.5%.
- **Search is more often sure of one answer.** With a tag per business it returns a single agent
  for 87.5% of questions instead of 59.5%, and that agent is wrong 1 time in 1,000. At 10,000
  agents with a tag per domain, a single agent is returned for 58.9% of questions instead of
  32.7%, and is wrong 1.6 times in 100 instead of 4.
- **A tag of 20 look-alike agents is not the same as a tag of 20 distinct ones.** Both catalogs end
  up searching 20 agents per tag, but the domain tag scores 87.2% right agent first against 98.1%
  for the business tag. The agents of one internet domain do the same kind of job on near
  identical material, so choosing between them stays hard.
- **An earlier estimate understated the gain.** It came from filtering answers already saved
  without tags (fifty business areas: right agent first 85.5% to 94.7%, as marked). A real search
  within a tag does better, because its candidates are drawn from inside the tag.
- **Not tested:** questions unrelated to anything in the catalog. The runs without tags have none
  to compare against.
- **The trade-off:** a user who searches one tag cannot find the agents of another.

The test scripts are in the server repository: `docs/searchtests/harness/wide1000_tags.py` and
`docs/searchtests/harness/web10000_tags.py`.
