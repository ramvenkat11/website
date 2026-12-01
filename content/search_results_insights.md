# Search test results: insights to consider for the Search quality page

Noted 2026-12-01. Five of these are now on the page, in a new section "What the results mean for
your agents" (docsrc/search/search-quality.html, content/pages/docs/search-quality.md, and the
built html/docs/search/search-quality.html). See "Status, 2026-12-01" at the end.

Sources: the results and misses tables in `content/search_testing_method.md` (figures of
2026-11-30), and the by-size tables in `content/search_10000_and_three_results.md`.

## Test results

1. **What costs accuracy is look-alike agents, not the agent count.** Going from 100 to 1,000
   business agents costs nothing: right agent first is 89.3% at 1,000, inside the 87.2% to 91.7%
   of the 100-agent catalogs. That catalog grew by adding unrelated organizations, so a request
   still competes with about 20 agents. The 10,000 catalog grew by repeating the same 40 jobs on
   new material, and there every doubling costs about 3.4 points of right agent first (81.0% at
   2,000, 77.6% at 4,000, 74.2% at 8,000, as judged, from the in-between sizes).
   For a customer: adding departments is free; cloning one agent across 50 product lines is not.

2. **The 16-point drop from 1,000 to 10,000 splits roughly into 11 points of size and 5 of
   catalog style.** 89.3% minus 73.0% is 16.3. Size: 3.32 doublings at 3.4 points is about 11.
   The remainder is style. This is arithmetic across two runs; the test session should confirm.

3. **Overlap reorders the top; it rarely pushes the right agent out.** From the university to
   the retailer, right agent first falls 6.4 points, but right agent in the result falls 2.0.

4. **Returning up to three rescues most first-place errors, at every size.** When the first
   agent is wrong, the right one is second or third 56% to 75% of the time (university 69%,
   clinic 70%, software 75%, corporation 63%, retailer 69%, fifty areas 61%, 10,000 agents 56%).
   That is worth 4.4 points at the university and 15.2 at 10,000 agents.

5. **The third result only matters at scale.** It adds 0.6 to 1.6 points on the business
   catalogs and 4.2 at 10,000.

## Misses

6. **Confident mistakes do not grow with size.** A single wrong agent is 0.4% to 1.4% of
   requests on every catalog, and 1.3% at 10,000. What grows is the unsure miss: three wrong
   agents go from 0.8% to 9.7%. As a catalog grows, search gets more cautious, not more wrong.

7. **A single result can be trusted.** Dividing single wrong by how often one agent is returned
   (81.0%, 73.0%, 73.6%, 75.7%, 65.1%, 65.7%, 39.9%), a single result is right about 97% to 99%
   of the time on every catalog (96.7% at 10,000). The one-result shares are from the 2026-11-29
   run and the wrong shares from 2026-11-30, so this needs confirming.

8. **Three results are a warning the client can use.** At 10,000 agents, 82% of misses arrive as
   three agents (9.7 of 11.8). A client can run a single result and ask the user when there are
   several.

9. **Search almost never refuses a real request.** 0.0% to 0.1% everywhere except the large
   corporation at 0.8%, an outlier the data does not explain.

10. **Most misses are ranking misses.** At 10,000 agents the right agent was among search's
    candidates for 93.9% of requests (as marked), though fewer were shown. The headroom is in
    ordering, not finding. This touches how search works, so it may not belong on the page.

## Languages

11. **The catalog's language matters, not the request's.** Spanish or German requests against an
    English catalog score 94.6%, the same as same-language. English requests against a Spanish
    or German catalog score 87.8% and 88.2%. Describing agents in English serves multilingual
    users best, on the two pairs tested.

## Open from the same review

- Ram is still thinking about "degrades only marginally" and "in the vast majority of cases" in
  "What the results show".

## Status, 2026-12-01

Checked against the saved live answers (s2oserver tests/searchruns), replayed through the
production picker at the shipped settings (up to three results), with every judge verdict on file.

On the page:
- The number of results as a confidence signal, and what it means for "Run the best match" against
  "Run only a lone match" (from 1, 7 and 8). New figures: with a lone match only, the wrong agent
  runs on 0.8% to 2.6% of requests (2.3% at 10,000) against 6.4% to 12.8% (27.0%); the user
  chooses on 19% to 35% (60%); the right agent is in that choice 93.1% to 96.8% on the business
  catalogs (89.1% at 1,000, at least 80.5% at 10,000).
- Look-alike agents, not the count (1). New: in the fifty-business catalog 88% of wrong first
  agents (1,449 as marked; 12% same business against 1.9% by chance) are another business's agent
  doing the same kind of job. At 10,000: 31% same domain, 28% same area, 41% elsewhere.
- Tags (new). Replay limited to the request's own business: right agent first 85.5% to 94.7% as
  marked, a single result 65.7% to 90.2%, single wrong 1.3% to 1.6%. 10,000 agents: area tag
  64.7% to 71.8%, domain tag 81.0%. Refusals rose to 1.3% and 3.5% in the replay, most likely
  because the capture holds fewer in-tag candidates than a real tag-filtered search would fetch.
- Unrelated requests (from 9 and the 10,000 refusal tables).
- English descriptions (11).

Left off, with the reason:
- 2 (the 16-point drop split into size and style): arithmetic across two runs, and no use to a
  reader deciding anything.
- 3 and 5 (overlap reorders the top; the third result matters only at scale): true, but they
  describe search, not a choice a user makes.
- 6 (confident mistakes do not grow): folded into the confidence-signal point.
- 10 (most misses are ranking misses): about how search works inside.
- Also tried and dropped: whether misses pile up on a few agents (only slightly more than chance:
  half the misses fall on 14% to 22% of agents against 18% to 29% by chance), and request length
  (every test request is 8 to 14 words, so the tests cannot say anything about short requests).

For Ram: the single-result figures do not agree between runs. The page's "One agent returned,
wrong" column (0.4% to 1.4%, 1.3% at 10,000) is lower than the replay with every verdict on file
(1.0% to 2.6%, 2.3% at 10,000; the 2026-11-29 judging also gave 2.3% at 10,000). The new section
uses ranges that hold under both ("under 3%", "about 97 in 100 or better", "about 95 in 100"), but
the table should be re-derived by the test session.
