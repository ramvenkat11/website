# Search test results: insights to consider for the Search quality page

Noted 2026-12-01. Not on the page yet. Ram will come back to this.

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
