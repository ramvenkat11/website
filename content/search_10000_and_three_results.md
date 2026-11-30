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

### Right agent first, as marked and as judged

This is the row for the table under "The numbers are likely lower than real use" in
`search_testing.md`. Same method: every question where search's first choice differed from the
answer key was judged blind (question plus the two agents in random order, no sign of which is
the key; the judge picks one, a tie, or neither). Search's choice counts as right when the judge
preferred it or called a tie.

| catalog | right agent first, as marked | as judged |
|---|---|---|
| web10000, a general internet assistant (10,000 agents) | 64.7% | 73.0% |

- **10,559 questions were judged** (2026-11-29): every one of the 29,959 where search's first
  choice differed from the key. 29 more got no result and cannot be judged as a pair.
- **Verdicts:** the key stood in 8,027 (76%); search's choice was better in 1,505; a tie in 990;
  neither agent fit in 37. So about three in four times the key stood, the same proportion as on
  the other catalogs.
- **The gap to the 1,000-agent catalog stays.** As judged, the 1,000-agent catalog is 89.2% and
  web10000 is 73.0%. Judging lifts both; it does not close the gap.
- **Each case was judged once.**

### When search shows a single result, how often is it wrong

A single result is the case that matters most, because nothing else is offered beside it.

| catalog | agents | one result shown | differs from the answer key, of all questions | truly wrong after a blind judge, of all questions | truly wrong, of the times one is shown |
|---|---|---|---|---|---|
| web10000, a general internet assistant | 10,000 | 39.9% | 3.7% | 2.3% | 5.9% |
| a catalog spanning fifty business areas | 1,000 | 65.7% | 1.3% | 0.64% | about 1.0% |

- **How the judging works.** For every question where the single result differed from the answer
  key, a blind judge was given the question and the two agents in random order, with no sign of
  which one the key names, and chose one, a tie, or neither. The result is truly wrong when the
  judge chose the key's agent or neither. This is the same method as the single-result figures
  in `search_testing.md`, so the "truly wrong" columns can sit beside those.
- **web10000 verdicts (2026-11-29).** 1,113 single results differed from the key. The judge
  preferred the key's agent in 700, preferred search's agent in 292, and called 121 a tie. So 413
  of the 1,113 (37%) were fair answers that the answer key counted as wrong.
- **The 1,000-agent row's judged figure is from the October judging** (0.64% of all questions,
  when 64.6% of questions showed one result). Its other two columns were measured on 2026-11-29.
- **The honest reading.** At 10,000 agents a single result is truly wrong about 1 time in 17. At
  1,000 agents it is about 1 time in 100. This is the clearest cost of the very large catalog.
- **Search is more cautious at this size.** It shows a single result for 39.9% of questions at
  10,000 agents against 65.7% at 1,000.
- **Showing up to three results does not change these figures.** A question that shows one
  result still shows one.

What must NOT be said: that accuracy is unchanged at 10,000 agents. The existing line "a catalog
of a thousand agents scores within a point of a catalog of a hundred" still holds; it does not
extend to 10,000 on this evidence.

---

## Saying "no match" at 10,000 agents

**At 10,000 agents search almost never says "no match".** This is the weakest result in the
test, and the website's refusal claims must not be extended to a catalog this large.

| kind of question | written | kept after the check | refused |
|---|---|---|---|
| about something else entirely | 300 | 194 | 0.5% (1 of 194) |
| in a covered domain, but no agent handles it | 600 | 33 | 9.1% (3 of 33) |

For comparison, at today's setting the six company catalogs refuse 98% to 100% of questions
about something else entirely, and 42% to 61% of same-world questions no agent covers. (The
"82% to 86%" in `search_testing.md` is from an older, stricter setting and is out of date.)

- **How the questions were made.** "Something else entirely" for a general internet assistant
  means requests no public tool could handle: commands to one organisation's equipment ("Open the
  bypass valve on reactor seven at our plant"), or one person's private things. "Covered domain,
  no agent" questions were written per domain, with that domain's 20 agents in view.
- **How they were checked.** Each candidate was searched live. A deliberately generous checker
  then saw the agents search found nearest to it (and the domain's 20) and dropped the question
  if any of them could reasonably take it. Only questions with no reasonable agent were kept.
- **Why almost nothing is refused.** Search refuses when even the best agent is too far from the
  question. That one distance limit was set on catalogs of 50 to 1,000 agents. With 10,000
  agents there is nearly always some agent inside the limit: "Tap furnace two at our steel mill
  now" lands on a mixing calculator.
- **The second row is thin.** Only 33 of 600 "no agent handles it" questions survived the check,
  because in a catalog this broad some agent almost always can take the question. Read 9.1% as
  "low", not as a precise figure.
- **A tighter limit trades real answers for refusals.** Replayed on the same saved answers:

| distance limit | right first answers lost | "something else" refused | "no agent handles it" refused |
|---|---|---|---|
| 0.37 (today) | 0.1% | 0.5% | 9.1% |
| 0.34 | 0.8% | 38.1% | 21.2% |
| 0.33 | 1.5% | 57.2% | 33.3% |
| 0.32 | 3.0% | 77.8% | 48.5% |
| 0.31 | 5.7% | 87.6% | 57.6% |
| 0.30 | 10.1% | 95.4% | 66.7% |

  No setting gives both. The limit that suits 10,000 agents is not the one that suits 100, and
  nothing in production changes it by catalog size today. No decision has been made.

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

## From 2,000 to 10,000 agents: what size alone costs

Measured 2026-11-30. The comparison with the 1,000-agent catalog above mixes size with catalog
style. This section removes that: the same web10000 catalog was cut down to 2,000, 3,000 ...
9,000 agents (whole domains at a time, each size inside the next), and each size was asked the
questions of its own agents. Same kind of agents, same question writer, same settings; only the
size changes. 132,000 live searches in all.

### Accuracy by size

| agents | questions | right agent first, as marked | as judged | right agent among those shown | one result shown | three results shown | right agent among the candidates |
|---|---|---|---|---|---|---|---|
| 2,000 | 5,994 | 76.7% | 81.0% | 89.7% | 53.5% | 33.4% | 98.2% |
| 3,000 | 8,989 | 74.2% | 79.2% | 87.9% | 50.4% | 36.7% | 97.5% |
| 4,000 | 11,984 | 71.9% | 77.6% | 86.3% | 47.9% | 39.0% | 96.9% |
| 5,000 | 14,981 | 70.6% | 76.7% | 85.4% | 45.7% | 41.5% | 96.5% |
| 6,000 | 17,979 | 69.7% | 76.1% | 84.6% | 44.5% | 42.9% | 96.1% |
| 7,000 | 20,974 | 68.1% | 75.1% | 83.4% | 42.9% | 44.5% | 95.6% |
| 8,000 | 23,970 | 66.9% | 74.2% | 82.3% | 41.7% | 46.1% | 95.0% |
| 9,000 | 26,964 | 65.6% | 73.5% | 81.2% | 40.7% | 47.4% | 94.4% |
| 10,000 | 29,959 | 64.7% | 73.0% | 80.4% | 39.9% | 48.4% | 93.9% |

- **No cliff.** Accuracy falls smoothly. Going from 2,000 to 10,000 agents costs 12 points as
  marked and 8 points as judged.
- **Each extra 1,000 agents costs less than the one before**: about 2.5 points from 2,000 to
  3,000, about 1 point from 9,000 to 10,000 (as marked).
- **Finding the right agent holds up; choosing it is what slips.** The right agent is among the
  candidates 98.2% of the time at 2,000 agents and still 93.9% at 10,000.
- **Search shows more results as the catalog grows.** One result is shown for 53.5% of
  questions at 2,000 agents and 39.9% at 10,000; three results go from 33.4% to 48.4%.
- **Style matters as much as size.** At 2,000 agents this catalog scores 76.7%; the 1,000-agent
  business catalog scores 85.5%. Most of that 9-point gap is the kind of catalog (many agents
  doing the same job on different material), not the extra 1,000 agents.

"As judged" uses the blind judge described earlier. "Among those shown" uses the rule shipped
on 2026-11-29 (one, two or three results).

### When one result is shown, by size

| agents | one result shown | differs from the answer key, of all questions | truly wrong after the blind judge, of all questions | truly wrong, of the times one is shown |
|---|---|---|---|---|
| 2,000 | 53.5% | 2.6% | 1.9% | 3.6% |
| 3,000 | 50.4% | 2.9% | 2.0% | 3.9% |
| 4,000 | 47.9% | 3.2% | 2.2% | 4.5% |
| 5,000 | 45.7% | 3.2% | 2.1% | 4.6% |
| 6,000 | 44.5% | 3.2% | 2.1% | 4.7% |
| 7,000 | 42.9% | 3.4% | 2.2% | 5.1% |
| 8,000 | 41.7% | 3.5% | 2.2% | 5.2% |
| 9,000 | 40.7% | 3.6% | 2.3% | 5.6% |
| 10,000 | 39.9% | 3.7% | 2.3% | 5.9% |

A single result is truly wrong for about 2% of all questions at every size from 2,000 to 10,000.
It rises only slightly with size because search shows a single result less often as the catalog
grows.

### Saying "no match", by size

| agents | "something else" kept | refused | "no agent handles it" kept | refused | real questions refused |
|---|---|---|---|---|---|
| 2,000 | 214 | 6.1% | 15 | 6.7% | 0.1% |
| 3,000 | 208 | 4.3% | 20 | 10.0% | 0.1% |
| 4,000 | 224 | 1.8% | 24 | 12.5% | 0.1% |
| 5,000 | 226 | 0.9% | 21 | 14.3% | 0.1% |
| 6,000 | 205 | 0.5% | 26 | 15.4% | 0.1% |
| 7,000 | 206 | 0.5% | 27 | 11.1% | 0.1% |
| 8,000 | 200 | 0.5% | 32 | 9.4% | 0.1% |
| 9,000 | 194 | 0.5% | 26 | 7.7% | 0.1% |
| 10,000 | 194 | 0.5% | 33 | 9.1% | 0.1% |

- **Refusal is weak at every size of this catalog, not only at 10,000.** Even at 2,000 agents
  only 6% of "something else entirely" questions are refused; from 5,000 agents up it is under
  1%. The earlier section's explanation (too many agents inside one fixed distance limit) is
  only part of it: this catalog's broad, general-purpose agents sit close to almost any request.
- **Real questions are almost never refused** (0.1% at every size).
- The "no agent handles it" columns rest on 15 to 33 questions per size. Read them as "low".

### Speed by size

Time for one search, measured inside the database, one question at a time, 100 questions per
row, on a real copy of each size.

| agents | 500 units (production's size): median | 90th percentile | 1,000 units: median | 90th percentile | 100 units: median | 90th percentile |
|---|---|---|---|---|---|---|
| 2,000 | 277 ms | 337 ms | 291 ms | 340 ms | 1,060 ms | 1,560 ms |
| 3,000 | 301 ms | 330 ms | 319 ms | 385 ms | 1,170 ms | 1,850 ms |
| 4,000 | 328 ms | 373 ms | 352 ms | 435 ms | 1,240 ms | 1,930 ms |
| 5,000 | 371 ms | 407 ms | 444 ms | 514 ms | 1,430 ms | 2,120 ms |
| 6,000 | 398 ms | 439 ms | 454 ms | 555 ms | 1,440 ms | 2,330 ms |
| 7,000 | 435 ms | 474 ms | 470 ms | 600 ms | 1,530 ms | 2,390 ms |
| 8,000 | 458 ms | 515 ms | 532 ms | 663 ms | 1,760 ms | 2,710 ms |
| 9,000 | 488 ms | 527 ms | 552 ms | 718 ms | 1,810 ms | 2,960 ms |
| 10,000 | 591 ms | 1,130 ms | 511 ms | 751 ms | 2,150 ms | 3,690 ms |

- **At production's size, search time grows in a straight line with the catalog**: about 30 ms
  for each extra 1,000 agents, from 277 ms at 2,000 agents to 488 ms at 9,000.
- **Nine in ten searches finish within about 530 ms at 9,000 agents** at production's size.
- The 10,000-agent row was measured a day earlier, which is why it does not sit exactly on the
  line. The two larger-database columns are within run-to-run variation of each other.
- At a fifth of production's size (100 units) every size takes over a second.

---

## Notes for whoever edits the website

- The "today (one or two)" column above was measured on 2026-11-29. `search_testing.md` gives
  slightly different "among the first two" figures for the same catalogs; those came from an
  earlier run. Do not mix the two columns in one table.
- The first catalog table in `search_testing.md` ("What we test against") would gain one row:
  a general internet assistant, 10,000 agents, 29,959 questions. The total becomes 44,959
  questions.
- `search_testing.md` says same-world questions no agent covers are refused "82% to 86% of the
  time". At today's setting the measured range on those catalogs is 42% to 61%. That line needs
  correcting whether or not the 10,000-agent row is added.
- The product is named Tactet in everything a visitor sees.
