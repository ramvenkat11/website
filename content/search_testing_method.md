# The test catalogs and how we test search

What we test Tactet's search against, and how. Figures are as of 2026-11-29.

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
3. Figures are reported per catalog. We never add catalogs together into one figure.

---

## What we measure

Search returns zero, one, two or three agents for a question.

- **Right agent first.** How often the first agent returned is the answer key's agent.
- **Recall.** The questions where the right agent was returned, divided by the number of
  questions.
- **Precision.** The questions where the right agent was returned, divided by the number of
  agents returned across all questions.
- **Single results.** How often search returns one agent, and how often that one agent is wrong.
  We measure this separately because nothing else is offered beside a single result.
- **No match.** How often search returns nothing for a question no agent should answer.

---

## The blind judge

The answer key names one agent for each question. To check whether search's choice also fits
the question, every question where search's first choice differs from the answer key is judged
again by a second LLM:

- The judge sees the question and the two agents' titles and descriptions, in random order.
- The judge does not know which agent is the answer key and which is search's choice.
- The judge picks one agent, calls a tie, or says neither fits.

Search's choice counts as right when the judge preferred it or called a tie. We report both
figures side by side, as marked and as judged. A single result counts as wrong only when the
judge chose the answer key's agent or neither.

About 2,000 questions were judged on the six business catalogs, and about 13,000 on the general
internet assistant and its smaller sizes. Each case is judged once.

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

We repeat the test with a catalog that is not in English, and with questions in one language
against agents described in another.

