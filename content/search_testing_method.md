# The test catalogs and how we test search

What we test Tactet's search against, and how. Figures are as of 2026-11-30.

---

## The catalogs

A catalog is a set of agents, each with a title and a plain-language description of two to five
sentences, the same as a real published agent. Every catalog comes with questions, and every
question has one agent marked as the correct answer.

| Catalog | What it imitates | Agents | Questions |
|---|---|---|---|
| A university | One campus: admissions, financial aid, degree audits, research compliance, facilities | 50 | 500 |
| A clinic group | A group of medical clinics: front desk, insurance and billing, orders, clinical quality and compliance | 50 | 500 |
| A software company | The internal agents of one software company | 100 | 2,000 |
| A large corporation | The departments of one large corporation | 100 | 1,000 |
| A retailer | A retailer's supply chain and merchandising | 100 | 1,000 |
| Fifty business areas | 50 different kinds of organization, 20 agents each | 1,000 | 10,000 |
| A general internet assistant | 25 areas of everyday life, 500 domains, 20 agents each | 10,000 | 29,959 |

That is 44,959 questions in total.

**The five business catalogs** each represent one organization. They differ on purpose in how much
their agents overlap. A university's agents sit well apart. A retailer's supply chain agents
share a great deal of ground. We report each catalog separately.

**Fifty business areas** is the scale test for company catalogs. It holds 50 unrelated kinds of
organization, such as an investment bank, a copper mine, a veterinary chain and a translation
agency, with 20 agents for each.

**A general internet assistant** is the max we have tested. It represents a company providing a general purpose search engine on the internet. It imitates everything
a person might ask a search engine to do for them, with one agent per job. The agents cross
subjects with 40 kinds of job, such as summarize, compare, calculate, monitor, translate and
plan, so the same job appears again and again on different material: a "compare prices" agent
for flights, another for laptops, another for insurance. 

**Sizes in between.** The general internet assistant was also cut down to 2,000, 3,000 and so on
up to 9,000 agents, whole domains at a time, each size contained in the next. Each size was asked
the questions of its own agents. Only the size changes, so the effect of size can be seen on its own.

---

## The agents and questions are written by an LLM

- **Agents.** An LLM writes the agents. In the two large catalogs it writes them one domain at a
  time, so the agents in a domain are aware of each other, as they would be in a real
  organization.
- **Questions.** An LLM writes each question from one agent's description alone, without seeing
  the rest of the catalog. The questions are phrased the way a person types into a search box. No
  question names an agent. Many are made hard on purpose: they mention something that belongs to
  one agent while asking for what another agent does.
- **The answer key** is the agent the question was written for. The business catalogs have 10
  questions per agent (20 for the software company). The general internet assistant has 3.

---

## How a test is run

1. Every question is asked of the live search service, with the code and the settings we ship.
   Nothing is modeled or estimated.
2. Each answer is compared with the answer key.
3. Where search's first agent differs from the answer key, a judging LLM decides which of the
   two is the right agent (see "The right agent, as judged").
4. Figures are reported per catalog. We never add catalogs together into one figure.

---

## What we measure

Search returns zero, one, two or three agents for a question.

All figures use the right agent as judged, described in the next section.

- **Right agent first.** How often the first agent returned is the right agent.
- **Recall.** The questions where the right agent was returned, divided by the number of
  questions.
- **Precision.** The questions where the right agent was returned, divided by the number of
  agents returned across all questions.
- **Single results.** How often search returns one agent, and how often that one agent is wrong.
  We measure this separately because nothing else is offered beside a single result.
- **No match.** How often search returns nothing for a question no agent should answer.

---

## The right agent, as judged

The answer key names one agent for each question, the one the question was written for. But a
question is written without sight of the rest of the catalog, so another agent can fit it just
as well or better. Counting only the answer key's agent would mark those answers wrong when a
person would accept them. So the figures we report use the right agent as judged, not as marked.

Every question where search's first agent differs from the answer key goes to a judging LLM:

- The judge is given the question and two agents: the answer key's agent and search's agent,
  each with its title and description.
- The two are shown in random order. The judge is not told which is the answer key and which is
  search's choice.
- The judge is asked to pick the one that should handle the question. It may also call a tie or
  say that neither fits.

Search's agent is the right agent when the judge picks it or calls a tie. Otherwise the answer
key's agent stands and search's answer is wrong. Where search's first agent is the answer key's
agent, nothing is judged and the answer is right.

Recall and precision look at every agent search returns, not just the first. When the answer
key's agent is not among them, each agent returned is judged against it in the same way. The
question counts as answered if any one of them is judged right.

About 30,000 pairs of agents were judged across all the catalogs. Each pair is judged once.

---

## Testing "no match"

Two kinds of question should get no agent, and each catalog has its own set of both:

- **Something else entirely.** A request the catalog has nothing to do with, such as brake pads
  asked of a university.
- **The catalog's own world, but nobody built that agent.** A request a user of that catalog
  would plausibly make, for a job no agent covers.

An LLM writes both sets with the catalog in view. A second, deliberately generous check then
removes any question that some agent could reasonably take, because returning that agent would
be correct. Only questions with no reasonable agent are kept.

The larger the catalog, the fewer such questions exist. A catalog of 10,000 agents covers so
much ground that a request with no suitable agent is rare: of 600 written to fall in a gap, an
agent could reasonably take 567. That is coverage doing its job, and it is why "no match"
matters most for smaller catalogs, where a user is more likely to ask for something nobody has
built yet.

---

## Other languages

We repeat the test on the large corporation catalog in five more languages: Spanish, German,
French, Mandarin and Japanese.

- An LLM translates every agent's title and description, every question, and every unrelated
  question. Agent names stay as they are.
- Each language is set up as its own catalog, the way a customer would set it up. English is set
  up again the same way, so every row compares like with like.
- **Same language:** each catalog is asked the questions in its own language.
- **Across languages:** a catalog in one language is asked questions in another, in both
  directions for five pairs of languages.
- Answers are judged as described above. Translation keeps the meaning, so each case is judged
  once in English and that verdict is used in every language.
- "No match" is tested with the catalog's 41 unrelated questions, translated the same way.

Every percentage is a share of the 1,000 questions, with the right agent as judged. The columns
from "Right agent first" to "Right agent not returned" add up to 100%.

| Catalog language | Question language | Recall | Right agent first | Right agent second | Right agent third | Right agent not returned | Unrelated questions refused |
|---|---|---|---|---|---|---|---|
| English | English | 95.7% | 88.6% | 5.8% | 1.3% | 4.3% | 100% |
| Spanish | Spanish | 94.7% | 85.4% | 6.9% | 2.4% | 5.3% | 90.2% |
| German | German | 93.7% | 86.9% | 4.6% | 2.2% | 6.3% | 85.4% |
| French | French | 95.4% | 86.9% | 7.1% | 1.4% | 4.6% | 68.3% |
| Mandarin | Mandarin | 95.5% | 88.4% | 5.7% | 1.4% | 4.5% | 85.4% |
| Japanese | Japanese | 95.0% | 86.2% | 7.3% | 1.5% | 5.0% | 75.6% |
| English | Spanish | 94.6% | 86.3% | 6.3% | 2.0% | 5.4% | 100% |
| Spanish | English | 87.8% | 80.8% | 5.9% | 1.1% | 12.2% | 100% |
| English | German | 94.6% | 86.7% | 5.7% | 2.2% | 5.4% | 100% |
| German | English | 88.2% | 80.9% | 5.3% | 2.0% | 11.8% | 100% |
| German | French | 91.0% | 82.9% | 5.9% | 2.2% | 9.0% | 100% |
| French | German | 92.4% | 84.0% | 7.1% | 1.3% | 7.6% | 97.6% |
| French | Spanish | 92.6% | 83.8% | 6.9% | 1.9% | 7.4% | 100% |
| Spanish | French | 91.7% | 84.7% | 5.7% | 1.3% | 8.3% | 100% |
| Mandarin | Japanese | 93.6% | 85.0% | 6.5% | 2.1% | 6.4% | 100% |
| Japanese | Mandarin | 94.0% | 86.1% | 6.3% | 1.6% | 6.0% | 97.6% |

---

## Test results

Every percentage is a share of all the questions asked of that catalog, with the right agent as
judged. The last four columns add up to 100%.

| Catalog | Agents | How much the agents overlap | Recall | Right agent first | Right agent second | Right agent third | Right agent not returned |
|---|---|---|---|---|---|---|---|
| A university | 50 | Low | 98.0% | 93.6% | 3.8% | 0.6% | 2.0% |
| A clinic group | 50 | Medium | 97.6% | 92.0% | 5.0% | 0.6% | 2.4% |
| A software company | 100 | Medium | 97.8% | 91.7% | 4.7% | 1.5% | 2.2% |
| A large corporation | 100 | Medium | 96.1% | 89.5% | 5.0% | 1.6% | 3.9% |
| A retailer | 100 | High | 96.0% | 87.2% | 7.7% | 1.1% | 4.0% |
| Fifty business areas | 1,000 | High | 95.7% | 89.3% | 5.2% | 1.3% | 4.3% |
| A general internet assistant | 10,000 | Very high | 88.2% | 73.0% | 11.0% | 4.2% | 11.8% |

---

## When search does not return the right agent

Each question here has a right agent, but search did not return it. Search either returned no
agent or returned only wrong ones. The columns split those questions by how many agents search
returned. Every percentage is a share of all the questions asked of that catalog, with the right
agent as judged. The first four columns add up to the total, which is 100% minus recall.

| Catalog | No agent returned | One agent returned, wrong | Two agents returned, both wrong | Three agents returned, all wrong | Total |
|---|---|---|---|---|---|
| A university | 0.0% | 1.2% | 0.0% | 0.8% | 2.0% |
| A clinic group | 0.0% | 1.0% | 0.0% | 1.4% | 2.4% |
| A software company | 0.1% | 1.1% | 0.2% | 0.8% | 2.2% |
| A large corporation | 0.8% | 1.4% | 0.4% | 1.3% | 3.9% |
| A retailer | 0.1% | 1.4% | 0.2% | 2.3% | 4.0% |
| Fifty business areas | 0.0% | 0.4% | 0.3% | 3.6% | 4.3% |
| A general internet assistant | 0.1% | 1.3% | 0.7% | 9.7% | 11.8% |
