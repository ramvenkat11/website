# Search at 10,000 agents, and showing up to three results

Source material for the website. Measured 2026-11-29 against the live search index, with the
statement and the settings production uses. Nothing is modelled. Numbers are per catalog and are
never added together. This adds to `search_testing.md`; it does not replace it.

The full engineering write-up is in the server repository:
`docs/searchtests/results/web10000.md`.

---

## What web10000 is

`web10000` is a test catalog of 10,000 agents. It is ten times the size of the largest catalog
we had tested before, and it is a different kind of catalog on purpose.

- **What it imitates.** Not one company. It imitates a general internet assistant: everything a
  person might ask a search engine to do for them, with one agent per job.
- **How it is laid out.** 25 broad areas (health, travel, personal finance, law, cooking,
  software, languages and so on). Each area has 20 domains, so 500 domains. Each domain has 20
  agents. 25 x 20 x 20 = 10,000.
- **What makes it hard.** The agents were written by crossing subjects with 40 kinds of job
  (summarise, compare, calculate, monitor, translate, plan and so on). So the same job appears
  again and again on different material: a "compare prices" agent for flights, another for
  laptops, another for insurance. A company catalog does not usually repeat itself this way.
- **How it was written.** Each agent has a title and a description of two to five sentences, the
  same as a real published agent. Each agent was indexed by the same call production uses when
  an agent is published. All 10,000 are in the index.
- **The questions.** 3 questions per agent, 29,959 in all, each written from that agent's
  description alone. The writer of a question never saw the other 9,999 agents. Every question
  has one agent counted as correct.

It is a stress test. No customer has a catalog like it. It answers: does search still work, and
is it still fast, when the catalog is very large and full of near-neighbours?

---

## Accuracy at 10,000 agents

| catalog | agents | questions | right agent first | right agent among those shown (one or two) |
|---|---|---|---|---|
| web10000, a general internet assistant | 10,000 | 29,959 | 64.7% | 75.8% |
| a catalog spanning fifty business areas | 1,000 | 10,000 | 85.5% | 91.5% |

What can be said:

- **Search still works at 10,000 agents.** The right agent is on screen three times out of four
  in a catalog built to be confusing.
- **The drop is not size alone.** The two catalogs differ in kind (public internet tools against
  internal company agents), in how the questions were written (3 per agent against 10, by a
  different model), and the search settings were tuned on catalogs of 50 to 1,000 agents and
  were not retuned. We have not yet separated these causes.
- **Finding the agent is not the weak point; choosing between neighbours is.** The right agent
  is among the candidates search considers for 93.9% of questions. 71% of wrong first results
  are an agent from a different domain doing the same kind of job.
- **Some "wrong" answers are fair.** A question written without sight of the other agents often
  truly fits several of them. The test still counts only one as right.
- **Subject matters more than size.** By area, "right agent first" runs from 77.3% (games and
  hobbies) to 46.0% (languages and translation). Areas about concrete things do best. Areas
  where many agents apply one method to different material do worst.

### When search shows a single result, how often is it wrong

A single result is the case that matters most, because nothing else is offered beside it.

| catalog | agents | one result shown | one shown and wrong, of all questions | one shown and wrong, of the times one is shown |
|---|---|---|---|---|
| web10000, a general internet assistant | 10,000 | 39.9% | 3.7% | about 9.3% |
| a catalog spanning fifty business areas | 1,000 | 65.7% | 1.3% | about 2.0% |

- **These are upper bounds, not like-for-like with `search_testing.md`.** Here a single result
  counts as wrong whenever it differs from the answer key. The single-result figures in
  `search_testing.md` (for example 0.64% for the 1,000-agent catalog) had a blind judge rule on
  every disagreement, which removes the cases where search's answer was also a fair one. Do not
  put the two kinds of figure in one table.
- **web10000 has not been judged that way.** It should have more fair-but-different answers than
  any other catalog, because each question was written without sight of the other 9,999 agents.
- **Search is more cautious at this size.** It shows a single result for 39.9% of questions at
  10,000 agents against 65.7% at 1,000.
- **Showing up to three results does not change these figures.** A question that shows one
  result still shows one.

What must NOT be said: that accuracy is unchanged at 10,000 agents. The existing line "a catalog
of a thousand agents scores within a point of a catalog of a hundred" still holds; it does not
extend to 10,000 on this evidence.

---

## Speed at 10,000 agents

Time for one search, measured inside the database, one question at a time, 100 questions per
row. A caller adds its own network time.

| catalog | agents | database size | median | 9 in 10 finish within |
|---|---|---|---|---|
| fifty business areas | 1,000 | production's size | 224 ms | 262 ms |
| web10000 | 10,000 | production's size | 591 ms | 1,130 ms |
| web10000 | 10,000 | twice production's size | 511 ms | 751 ms |

- The website's "about 200 milliseconds" holds at 1,000 agents.
- At 10,000 agents a search takes about 0.6 seconds. "Searching a thousand agents is as fast as
  searching a hundred" must not be stretched to ten thousand.
- At 10,000 agents search no longer reads every agent's full index. It first takes the nearest
  agents by title and by description, then reads the detail for those only. Reading everything
  would take about 6.7 seconds; this step is what keeps it under a second, and it cost no
  measurable accuracy (63.9% without it on a 2,656-question sample, 64.7% with it).
- Not measured: speed with many searches at once on a 10,000-agent catalog. Our run reached
  about 8 searches a second and we have not found what limits it.

---

## Showing up to three results

Until 2026-11-29 search showed one agent when the best match was clearly ahead, otherwise two,
and never three. We replayed every saved answer to see what a third result would add. No question was
asked again; each saved answer already holds the full ranked list.

**The rule tested.** One result is shown exactly as before. Where two would be shown, a third is
added unless it is clearly behind the second.

### Right agent among those shown

| catalog | agents | questions | today (one or two) | third added when close | third always added | gain, third always added |
|---|---|---|---|---|---|---|
| a university | 50 | 500 | 95.8% | 96.6% | 96.8% | +1.0 |
| a clinic group | 50 | 500 | 96.4% | 97.2% | 97.2% | +0.8 |
| a software company's internal agents | 100 | 2,000 | 94.6% | 96.3% | 96.5% | +1.9 |
| a large corporation's departments | 100 | 1,000 | 92.3% | 94.2% | 94.5% | +2.2 |
| a retailer's supply chain | 100 | 1,000 | 92.7% | 93.8% | 93.9% | +1.2 |
| fifty business areas | 1,000 | 10,000 | 91.5% | 93.2% | 93.3% | +1.8 |
| web10000 | 10,000 | 29,959 | 75.8% | 80.4% | 80.7% | +4.9 |

"Third added when close" means the third's score is within 1.0 of the second's.

### How often each number of results is shown

| catalog | one shown (same under every rule) | two shown today | three shown, third added when close | three shown, third always added |
|---|---|---|---|---|
| a university | 81.0% | 19.0% | 11.8% | 19.0% |
| a clinic group | 73.0% | 27.0% | 12.8% | 27.0% |
| a software company's internal agents | 73.6% | 26.4% | 16.0% | 26.4% |
| a large corporation's departments | 75.7% | 23.5% | 13.4% | 23.5% |
| a retailer's supply chain | 65.1% | 34.8% | 18.1% | 34.8% |
| fifty business areas | 65.7% | 34.3% | 23.6% | 34.3% |
| web10000 | 39.9% | 60.0% | 48.4% | 60.0% |

### What it means

- **On company catalogs a third result adds 1 to 2 points.** When three are shown, the third is
  the right agent only 3% to 9% of the time. The rest of the time it is one more wrong choice on
  screen.
- **On the very large catalog it adds about 5 points.**
- **Adding the third only when it is close keeps nearly all of the gain** (it gives up 0.3
  points at most) and shows three results about a third less often.
- **These figures say the right agent is on screen.** They do not say the person or the model
  then picks it out of three.

**Decided and shipped on 2026-11-29.** Production now uses the "third added when close" rule:
search returns zero, one, two or three agents. Website text that says "zero, one, or two agents"
(`page-search.md`) and "never more" than two (`search_testing.md`) is now out of date. In the
tables above, "today (one or two)" is the rule before this change.

---

## Notes for whoever edits the website

- The "today (one or two)" column above was measured on 2026-11-29. `search_testing.md` gives
  slightly different "among the first two" figures for the same catalogs; those came from an
  earlier run. Do not mix the two columns in one table.
- The first catalog table in `search_testing.md` ("What we test against") would gain one row:
  a general internet assistant, 10,000 agents, 29,959 questions. The total becomes 44,959
  questions.
- The product is named Tactet in everything a visitor sees.
