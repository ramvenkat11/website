# Tactet search compared with two premier models, answer against answer

When Tactet's search and two premier LLMs each name an agent for the same request, how often is
Search's answer as good as theirs? This page describes how we tested that and what we found.
Figures are as of 2026-12-24.

**Across all 11 catalogs and 11,000 requests, Search's answer was as good as or better than both
models' answers on 92.5% of the requests. The same measure for the models was 89.2% for OpenAI's
gpt-6.2-sol and 86.9% for Google's Gemini 4 Hydrogen.**

---

## The catalogs and the requests

We used the same eleven catalogs and the same requests as in "Tactet search compared with two
premier models". The catalogs range from 50 to 10,000 agents. Each agent has a title and a
description, like a real published agent. Each catalog has 1,000 requests. The requests were written
without sight of any agent, and each asks for one thing.

## How we tested

For every request, three systems each named one agent:

- **OpenAI's gpt-6.2-sol** read every title and description in the catalog and named the one agent
  that best fits the request.
- **Google's Gemini 4 Hydrogen**, with thinking set to low, did the same.
- **Tactet search** returned one agent.

No system was allowed to answer that no agent fits. Each had to name an agent for every request,
including requests that no agent in the catalog really handles.

Each model received the whole catalog and all of that catalog's requests in a single call.


## How we evaluated

**Requests where all three gave the same agent were not judged.** There is nothing to compare, so
Search counts as being as good as both models. The table shows how many requests this was.

**Every other request was judged.** That was 4,060 of the 11,000 requests, with 8,880 answers
between them.

- The judges were separate sessions of **Anthropic's Claude Fable 5.2**, 32 in all.
- For each request, a judge read the request and the title and description of each different agent
  that was named.
- The agents were labeled A, B and C in random order. The judge was not told which system had named
  which agent.
- Every answer was judged the same way, whether it came from Search or from a model.
- The judge did not grade any answer on its own. It ranked the agents named for a request against
  each other: 1 for the best, with the same number for agents that are equally good. It recorded a
  one-sentence reason for each.

The judges followed written rules, fixed before any judging began.

### When an agent fits a request

1. **Subject.** If the description covers the subject of the request, the agent fits, whatever
   action the request asks for.
2. **Broader and narrower.** A broader term in the description covers a narrower term in the
   request. A broader term in the request is not covered by a narrower term in the description.
3. **Wholes and parts.** A whole in the description covers a part of it in the request. A whole in
   the request is not covered by a part in the description.
4. **Synonyms and acronyms** match in both directions.
5. **Part of the request.** An agent that does part of the request fits. The exception is a request
   for B where B depends on A: an agent that does only B does not fit. For "Get my past income and
   organize it into a table", an agent that only organizes data into a table does not fit.
6. **Exclusions.** If the description says the agent does not do an action, the agent does not fit a
   request for that action. The exclusion covers only the action it names. Take an agent that
   "issues refunds; does not issue store credit". It does not fit "Give me store credit for order
   8812". It does fit "Explain how store credit works".

### Which answer is better

- a. An agent that fits the request is better than one that does not.
- b. When both fit, the agent whose description says it does the thing asked is better.
- c. When both fit, the agent whose description names the exact thing is better than one that covers
  it only under a wider word.
- d. When neither fits, the one whose description is nearer to what the request is about is better.
  If there is no clear difference, they are equal.
- e. The judge decides from the words in the descriptions, not from a guess about which department
  would normally own the request.

### What the table counts

For each request we compare Search's answer with each model's answer. Search's answer is **as good
or better** when it is the same agent, or when the judge did not rank it below the model's answer.
Every request then falls into one of three groups: Search's answer was as good as or better than
both models' answers, than one model's only, or than neither. The three groups add up to 100%.

The last two columns apply the same measure to each model: how often its answer was as good as or
better than both of the other two systems' answers.

## Results

| Catalog | Agents | Requests | All three gave the same agent (not judged) | Search as good or better than both models | Than one model only | Than neither model | Same measure, gpt-6.2-sol | Same measure, Gemini 4 Hydrogen |
|---|---|---|---|---|---|---|---|---|
| Campus | 50 | 1,000 | 73.8% | 95.8% | 1.1% | 3.1% | 90.4% | 92.4% |
| Clinic | 50 | 1,000 | 70.5% | 97.3% | 1.2% | 1.5% | 89.3% | 91.0% |
| Large corporation | 100 | 1,000 | 61.0% | 93.5% | 2.6% | 3.9% | 88.0% | 86.7% |
| Supply chain | 100 | 1,000 | 60.1% | 88.7% | 3.8% | 7.5% | 91.1% | 87.0% |
| Software company | 100 | 1,000 | 54.5% | 90.3% | 3.4% | 6.3% | 89.3% | 84.1% |
| Retailer 100 | 100 | 1,000 | 68.3% | 95.4% | 1.8% | 2.8% | 93.5% | 90.8% |
| Hospital group | 100 | 1,000 | 72.0% | 94.0% | 2.5% | 3.5% | 93.5% | 89.5% |
| State human services | 100 | 1,000 | 63.9% | 91.8% | 2.7% | 5.5% | 86.5% | 84.6% |
| Retailer 500 | 500 | 1,000 | 69.1% | 92.7% | 1.7% | 5.6% | 91.6% | 91.7% |
| Retailer 1,000 | 1,000 | 1,000 | 67.2% | 93.0% | 2.5% | 4.5% | 91.7% | 89.8% |
| **Ten catalogs** |  | **10,000** | **66.0%** | **93.2%** | **2.3%** | **4.4%** | **90.5%** | **88.8%** |
| General internet assistant | 10,000 | 1,000 | 33.6% | 84.8% | 5.5% | 9.7% | 76.5% | 68.4% |
| **All eleven** |  | **11,000** | **63.1%** | **92.5%** | **2.6%** | **4.9%** | **89.2%** | **86.9%** |

## How to read the table

- The "All three gave the same agent" column is not a fourth group. Those requests are inside "as
  good or better than both models". The three columns after it add up to 100%.
- Every system had to name an agent for every request. So an answer can be as good as the others
  when none of them fits.

## Requests in other languages

Does Tactet search give the same answer when the same request is asked in another language?

- We took the 1,000 English requests for the Large corporation catalog.
- OpenAI's gpt-6.1-terra translated each one into Spanish, German, French, Chinese (Simplified)
  and Japanese.
- The catalog stayed in English. We sent each translated request to Tactet search and compared the
  agent it returned with the agent it returned for the English request.
- Tactet search returns the same agent every time it gets the same request, so any difference comes
  from the language of the request.

| Request language | Requests | Same agent as for English | Different agent |
|---|---|---|---|
| Spanish | 1,000 | 843 (84.3%) | 157 (15.7%) |
| German | 1,000 | 855 (85.5%) | 145 (14.5%) |
| French | 1,000 | 846 (84.6%) | 154 (15.4%) |
| Chinese (Simplified) | 1,000 | 829 (82.9%) | 171 (17.1%) |
| Japanese | 1,000 | 829 (82.9%) | 171 (17.1%) |
| **All five** | **5,000** | **4,202 (84.0%)** | **798 (16.0%)** |

### Compared with the two models

We then compared Search's answer to each translated request with the answers the two models gave to
the English request, using the same measure as the main table. Where Search returned a different
agent for a translated request, Claude Fable 5.2 judged it the same way as above: blind, against the
other agents named for that request, with the same rules. The judge read the English request.

| Request language | Requests | Search as good or better than both models | Than one model only | Than neither model |
|---|---|---|---|---|
| Spanish | 1,000 | 90.7% | 2.3% | 7.0% |
| German | 1,000 | 90.2% | 2.7% | 7.1% |
| French | 1,000 | 89.5% | 3.3% | 7.2% |
| Chinese (Simplified) | 1,000 | 90.2% | 2.2% | 7.6% |
| Japanese | 1,000 | 89.4% | 3.4% | 7.2% |
| **All five** | **5,000** | **90.0%** | **2.8%** | **7.2%** |
