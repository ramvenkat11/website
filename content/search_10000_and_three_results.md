# Search at 10,000 agents, and showing up to three results

Source material for the website. Measured 2026-11-29 and 2026-11-30 against the live search
index, with the statement production uses. Every figure uses the setting of release 40
(2026-11-30): one result is shown only when the best match is ahead of the next by 1.7. The right
agent is as judged unless a column says "as marked". Nothing is modelled. Numbers are per catalog and are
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

| catalog | agents | questions | right agent first | right agent among those shown (one, two or three) |
|---|---|---|---|---|
| web10000, a general internet assistant | 10,000 | 29,959 | 73.0% | 88.2% |
| a catalog spanning fifty business areas | 1,000 | 10,000 | 89.3% | 95.7% |

What can be said:

- **Search still works at 10,000 agents.** The right agent is on screen nearly nine times in ten
  in a catalog built to be confusing.
- **The drop is not size alone.** The two catalogs differ in kind (public internet tools against
  internal company agents), in how the questions were written (3 per agent against 10, by a
  different model), and the search settings were tuned on catalogs of 50 to 1,000 agents and
  were not retuned. We have not yet separated these causes.
- **Finding the agent is not the weak point; choosing between neighbours is.** The answer key's
  agent is among the candidates search considers for 93.9% of questions. 71% of first results
  that differ from the answer key are an agent from a different domain doing the same kind of job.
- **Some answers that differ from the answer key are fair.** A question written without sight of
  the other agents often truly fits several of them. That is why the figures here are judged.
- **Subject matters more than size.** By area, "right agent first" (as marked) runs from 77.3% (games and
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
- **The gap to the 1,000-agent catalog stays.** As judged, the 1,000-agent catalog is 89.3% and
  web10000 is 73.0%. Judging lifts both; it does not close the gap.
- **Each case was judged once.**

### When search shows a single result, how often is it wrong

A single result is the case that matters most, because nothing else is offered beside it.

| catalog | agents | one result shown | differs from the answer key, of all questions | truly wrong after a blind judge, of all questions | truly wrong, of the times one is shown |
|---|---|---|---|---|---|
| web10000, a general internet assistant | 10,000 | 32.7% | 2.2% | 1.3% | 4.0% |
| a catalog spanning fifty business areas | 1,000 | 59.5% | 0.8% | 0.4% | 0.7% |

- **How the judging works.** For every question where the single result differed from the answer
  key, a blind judge was given the question and the two agents in random order, with no sign of
  which one the key names, and chose one, a tie, or neither. The result is truly wrong when the
  judge chose the key's agent or neither. This is the same method as the single-result figures
  in `search_testing.md`, so the "truly wrong" columns can sit beside those.
- **web10000 verdicts.** 653 single results differed from the key. The judge preferred the key's
  agent in 390, preferred search's agent in 191, and called 72 a tie. So 263 of the 653 (40%)
  were fair answers that the answer key counted as wrong.
- **The honest reading.** At 10,000 agents a single result is truly wrong about 1 time in 25. At
  1,000 agents it is about 1 time in 140. This is the clearest cost of the very large catalog.
- **Search is more cautious at this size.** It shows a single result for 32.7% of questions at
  10,000 agents against 59.5% at 1,000.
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
row. A caller adds its own network time. Production runs the database at 1,000 processing units
or more.

| catalog | agents | database computing power | median | 9 in 10 finish within |
|---|---|---|---|---|
| fifty business areas | 1,000 | 500 processing units | 224 ms | 262 ms |
| web10000 | 10,000 | 1,000 processing units | 511 ms | 751 ms |

- The website's "about 200 milliseconds" holds at 1,000 agents. That was measured at 500
  processing units; it was not repeated at 1,000.
- At 10,000 agents a search takes about half a second. "Searching a thousand agents is as fast as
  searching a hundred" must not be stretched to ten thousand.
- At 10,000 agents search no longer reads every agent's full index. It first takes the nearest
  agents by title and by description, then reads the detail for those only. Reading everything
  would take about 6.7 seconds; this step is what keeps it under a second, and it cost no
  measurable accuracy (63.9% without it on a 2,656-question sample, 64.7% with it).

---

## Showing up to three results

Until 2026-11-29 search showed one agent when the best match was clearly ahead, otherwise two,
and never three. We replayed every saved answer to see what a third result would add. No question was
asked again; each saved answer already holds the full ranked list. The tables below are at
today's setting (1.7) and as judged.

**The rule tested.** One result is shown exactly as before. Where two would be shown, a third is
added unless it is clearly behind the second.

### Right agent among those shown

| catalog | agents | questions | one or two only | third added when close (shipped) | third always added | gain, third always added |
|---|---|---|---|---|---|---|
| a university | 50 | 500 | 97.4% | 98.0% | 98.0% | +0.6 |
| a clinic group | 50 | 500 | 97.0% | 97.6% | 97.6% | +0.6 |
| a software company's internal agents | 100 | 2,000 | 96.3% | 97.8% | 97.9% | +1.6 |
| a large corporation's departments | 100 | 1,000 | 94.5% | 96.1% | 96.4% | +1.9 |
| a retailer's supply chain | 100 | 1,000 | 94.9% | 96.0% | 96.1% | +1.2 |
| fifty business areas | 1,000 | 10,000 | 94.5% | 95.7% | 95.7% | +1.2 |
| web10000 | 10,000 | 29,959 | 84.0% | 88.2% | 88.4% | +4.4 |

"Third added when close" means the third's score is within 1.0 of the second's.

### How often each number of results is shown

| catalog | one shown (same under every rule) | two shown, one or two only | three shown, third added when close | three shown, third always added |
|---|---|---|---|---|
| a university | 77.6% | 22.4% | 13.4% | 22.4% |
| a clinic group | 67.4% | 32.6% | 16.0% | 32.6% |
| a software company's internal agents | 67.8% | 32.1% | 19.6% | 32.1% |
| a large corporation's departments | 70.7% | 28.5% | 15.5% | 28.5% |
| a retailer's supply chain | 59.3% | 40.6% | 21.6% | 40.6% |
| fifty business areas | 59.5% | 40.5% | 27.8% | 40.5% |
| web10000 | 32.7% | 67.2% | 54.1% | 67.2% |

### What it means

- **On company catalogs a third result adds under 2 points.** When three are shown, the third is
  the right agent only 4% to 10% of the time. The rest of the time it is one more wrong choice on
  screen.
- **On the very large catalog it adds about 4 points.**
- **Adding the third only when it is close keeps nearly all of the gain** (it gives up 0.3
  points at most) and shows three results a third to a half less often on company catalogs, and
  a fifth less often at 10,000 agents.
- **These figures say the right agent is on screen.** They do not say the person or the model
  then picks it out of three.

**Decided and shipped on 2026-11-29.** Production now uses the "third added when close" rule:
search returns zero, one, two or three agents. Website text that says "zero, one, or two agents"
(`page-search.md`) and "never more" than two (`search_testing.md`) is now out of date. In the
tables above, "one or two only" is the rule before this change. On 2026-11-30 (release 40) the
one-result setting moved from 1.4 to 1.7, so a single result is shown less often; every figure in
this document uses 1.7.

---

## From 2,000 to 10,000 agents: what size alone costs

Measured 2026-11-30. The comparison with the 1,000-agent catalog above mixes size with catalog
style. This section removes that: the same web10000 catalog was cut down to 2,000, 3,000 ...
9,000 agents (whole domains at a time, each size inside the next), and each size was asked the
questions of its own agents. Same kind of agents, same question writer, same settings; only the
size changes. 132,000 live searches in all.

### Accuracy by size

| agents | questions | right agent first, as marked | as judged | right agent among those shown, as judged | one result shown | three results shown | right agent among the candidates |
|---|---|---|---|---|---|---|---|
| 2,000 | 5,994 | 76.7% | 81.0% | 93.1% | 46.1% | 38.9% | 98.2% |
| 3,000 | 8,989 | 74.2% | 79.2% | 92.2% | 43.0% | 42.3% | 97.5% |
| 4,000 | 11,984 | 71.9% | 77.6% | 91.1% | 40.6% | 44.6% | 96.9% |
| 5,000 | 14,981 | 70.6% | 76.7% | 90.5% | 38.6% | 46.9% | 96.5% |
| 6,000 | 17,979 | 69.7% | 76.2% | 90.1% | 37.4% | 48.4% | 96.1% |
| 7,000 | 20,974 | 68.1% | 75.1% | 89.6% | 35.9% | 49.9% | 95.6% |
| 8,000 | 23,970 | 66.9% | 74.3% | 89.1% | 34.5% | 51.6% | 95.0% |
| 9,000 | 26,964 | 65.6% | 73.5% | 88.5% | 33.5% | 52.9% | 94.4% |
| 10,000 | 29,959 | 64.7% | 73.0% | 88.2% | 32.7% | 54.1% | 93.9% |

- **No cliff.** Accuracy falls smoothly. Going from 2,000 to 10,000 agents costs 12 points as
  marked and 8 points as judged.
- **Each extra 1,000 agents costs less than the one before**: about 2.5 points from 2,000 to
  3,000, about 1 point from 9,000 to 10,000 (as marked).
- **Finding the right agent holds up; choosing it is what slips.** The answer key's agent is
  among the candidates 98.2% of the time at 2,000 agents and still 93.9% at 10,000.
- **Search shows more results as the catalog grows.** One result is shown for 46.1% of
  questions at 2,000 agents and 32.7% at 10,000; three results go from 38.9% to 54.1%.
- **Style matters as much as size.** At 2,000 agents this catalog scores 81.0% right agent
  first, as judged; the 1,000-agent business catalog scores 89.3%. Most of that 8-point gap is
  the kind of catalog (many agents doing the same job on different material), not the extra
  1,000 agents.

"As judged" uses the blind judge described earlier. "Among those shown" uses today's rule (one,
two or three results, release 40).

### When one result is shown, by size

| agents | one result shown | differs from the answer key, of all questions | truly wrong after the blind judge, of all questions | truly wrong, of the times one is shown |
|---|---|---|---|---|
| 2,000 | 46.1% | 1.6% | 1.1% | 2.3% |
| 3,000 | 43.0% | 1.8% | 1.2% | 2.7% |
| 4,000 | 40.6% | 2.1% | 1.3% | 3.3% |
| 5,000 | 38.6% | 2.0% | 1.3% | 3.2% |
| 6,000 | 37.4% | 2.0% | 1.3% | 3.4% |
| 7,000 | 35.9% | 2.1% | 1.3% | 3.6% |
| 8,000 | 34.5% | 2.1% | 1.3% | 3.6% |
| 9,000 | 33.5% | 2.2% | 1.3% | 3.8% |
| 10,000 | 32.7% | 2.2% | 1.3% | 4.0% |

A single result is truly wrong for 1.1% to 1.3% of all questions at every size from 2,000 to 10,000.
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

| agents | 1,000 units: median | 90th percentile | 500 units: median | 90th percentile | 100 units: median | 90th percentile |
|---|---|---|---|---|---|---|
| 2,000 | 291 ms | 340 ms | 277 ms | 337 ms | 1,060 ms | 1,560 ms |
| 3,000 | 319 ms | 385 ms | 301 ms | 330 ms | 1,170 ms | 1,850 ms |
| 4,000 | 352 ms | 435 ms | 328 ms | 373 ms | 1,240 ms | 1,930 ms |
| 5,000 | 444 ms | 514 ms | 371 ms | 407 ms | 1,430 ms | 2,120 ms |
| 6,000 | 454 ms | 555 ms | 398 ms | 439 ms | 1,440 ms | 2,330 ms |
| 7,000 | 470 ms | 600 ms | 435 ms | 474 ms | 1,530 ms | 2,390 ms |
| 8,000 | 532 ms | 663 ms | 458 ms | 515 ms | 1,760 ms | 2,710 ms |
| 9,000 | 552 ms | 718 ms | 488 ms | 527 ms | 1,810 ms | 2,960 ms |
| 10,000 | 511 ms | 751 ms | 591 ms | 1,130 ms | 2,150 ms | 3,690 ms |

- **At 1,000 units, search time grows roughly in a straight line with the catalog**: about 35 ms
  for each extra 1,000 agents, from 291 ms at 2,000 agents to 552 ms at 9,000.
- **Nine in ten searches finish within about 720 ms at 9,000 agents**, and 751 ms at 10,000.
- The 10,000-agent row was measured a day earlier, which is why it does not sit exactly on the
  line. The 1,000-unit and 500-unit columns are within run-to-run variation of each other: from
  2,000 to 9,000 agents, doubling the units did not make a search faster.
- At 100 units every size takes over a second.

---

## Notes for whoever edits the website

- Every figure here uses release 40's setting (1.7) and is as judged unless marked. Copies of
  these tables made before 2026-11-30 used 1.4 and are out of date. Do not mix the two.
- The first catalog table in `search_testing.md` ("What we test against") would gain one row:
  a general internet assistant, 10,000 agents, 29,959 questions. The total becomes 44,959
  questions.
- `search_testing.md` says same-world questions no agent covers are refused "82% to 86% of the
  time". At today's setting the measured range on those catalogs is 42% to 61%. That line needs
  correcting whether or not the 10,000-agent row is added.
- The product is named Tactet in everything a visitor sees.
