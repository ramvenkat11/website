# Tactet search compared with two premier models

Can Tactet's search pick the right agent from a catalog as well as premier LLMs that read the whole
catalog? This page describes how we tested that and what we found. The catalogs and the requests
were written for the test. Figures are as of 2026-12-19, with the search that runs in production
today.

**Across all 11 catalogs and 11,000 requests, Search's agent was right 99.6% of the time, and its
answer that no agent fits was right 89.2% of the time.**

| All 11 catalogs | Requests | Right when Search returns an agent | Right when Search returns no agent |
|---|---|---|---|
| All requests | 11,000 | 99.6% | 89.2% |

---

## The catalogs

We tested eleven catalogs, from 50 to 10,000 agents. Each agent has a title and a description, like
a real published agent.

| Catalog | Agents | What it represents |
|---|---|---|
| Campus | 50 | One university campus: admissions, financial aid, degree audits, research compliance, facilities |
| Clinic | 50 | A group of medical clinics: front desk, insurance and billing, orders, clinical quality and compliance |
| Large corporation | 100 | One large corporation, all its departments |
| Retailer 100 | 100 | A large retailer, all its departments: buying, inventory, warehouses, transport, stores, pricing, online orders, customer service, finance, HR |
| Hospital group | 100 | A hospital group, all its departments: appointments, wards and beds, clinical records, pharmacy, laboratory and imaging, billing, supplies, facilities, staffing, patient relations |
| Software company | 100 | One software company, all its internal teams |
| Supply chain | 100 | A retailer's supply chain and merchandising |
| State human services | 100 | A US state's Department of Human Services: food and cash assistance, Medicaid eligibility, child and adult protective services, child care, child support, fraud, appeals, call center, HR, finance, IT |
| Retailer 500 | 500 | A large US retailer, all its departments, from buying and stores to marketing, legal, payments and a marketplace for outside sellers |
| Retailer 1,000 | 1,000 | The same business as Retailer 500, with more agents |
| General internet assistant | 10,000 | An assistant for the public, across 25 areas such as travel, health, personal finance, software, law and pets |

## The requests

Each catalog has 1,000 requests. OpenAI's gpt-5.2 wrote them **without seeing any agent**. It was
given only the one line in the "What it represents" column. It listed the kinds of people who would
use an assistant there, such as a store manager or a caseworker, and wrote requests for each of them
in their own words.

Each request asks for one thing. Google's Gemini Decision checked every request, and only those that
ask for exactly one thing were kept.

Because the writer never saw the catalog, the requests do not borrow wording from the descriptions.
Many ask for things no agent in the catalog does.

## How we tested

For every request, three answers were compared:

- **OpenAI's gpt-6.2-sol** read every title and description in the catalog and named the one agent
  that fits the request, or answered that no agent fits.
- **Google's Gemini 4 Hydrogen** did the same.
- **Tactet search** returned one agent, or no agent when it found that none of the catalog's agents
  can handle the request.

Where the two models gave the same answer, we call the request a **consensus** request. Where they
gave different answers, it is a **non-consensus** request.

A third model, **Anthropic's Claude Opus 5.5**, judged Search's answer whenever it differed from the
models' answer. It read the request and the title and description of every agent named.

- On consensus requests, Search's answer counts as wrong only when it is clearly wrong: the agent
  does something other than what the request asks, or Search said no agent fits when the models'
  agent clearly does.
- On non-consensus requests, the judge read all three answers. Search's answer counts as wrong when
  it was not acceptable.

We report two numbers:

- **Right when Search returns an agent**: of the requests where Search returned an agent, the share
  where that agent was right.
- **Right when Search returns no agent**: of the requests where Search returned no agent, the share
  where that was right.

## Results: catalogs up to 1,000 agents

**Consensus requests**

| Catalog | Agents | Requests | Right when Search returns an agent | Right when Search returns no agent |
|---|---|---|---|---|
| Campus | 50 | 876 | 99.8% | 94.1% |
| Clinic | 50 | 793 | 100.0% | 89.3% |
| Large corporation | 100 | 774 | 100.0% | 98.3% |
| Retailer 100 | 100 | 810 | 100.0% | 97.1% |
| Hospital group | 100 | 803 | 100.0% | 93.4% |
| Software company | 100 | 761 | 100.0% | 97.4% |
| Supply chain | 100 | 646 | 100.0% | 96.9% |
| State human services | 100 | 725 | 100.0% | 85.4% |
| Retailer 500 | 500 | 801 | 99.7% | 88.5% |
| Retailer 1,000 | 1,000 | 655 | 100.0% | 72.6% |
| **All ten catalogs** | | **7,644** | **99.9%** | **92.7%** |

**Non-consensus requests**

| Catalog | Agents | Requests | Right when Search returns an agent | Right when Search returns no agent |
|---|---|---|---|---|
| Campus | 50 | 124 | 97.4% | 82.4% |
| Clinic | 50 | 207 | 100.0% | 89.0% |
| Large corporation | 100 | 226 | 85.4% | 86.0% |
| Retailer 100 | 100 | 190 | 92.6% | 82.2% |
| Hospital group | 100 | 197 | 100.0% | 85.6% |
| Software company | 100 | 239 | 100.0% | 92.0% |
| Supply chain | 100 | 354 | 100.0% | 93.6% |
| State human services | 100 | 275 | 100.0% | 67.8% |
| Retailer 500 | 500 | 199 | 96.2% | 76.7% |
| Retailer 1,000 | 1,000 | 345 | 100.0% | 83.7% |
| **All ten catalogs** | | **2,356** | **97.1%** | **84.7%** |

**All requests**

| Catalog | Agents | Requests | Right when Search returns an agent | Right when Search returns no agent |
|---|---|---|---|---|
| Campus | 50 | 1,000 | 99.7% | 91.5% |
| Clinic | 50 | 1,000 | 100.0% | 89.2% |
| Large corporation | 100 | 1,000 | 98.3% | 94.6% |
| Retailer 100 | 100 | 1,000 | 99.3% | 93.7% |
| Hospital group | 100 | 1,000 | 100.0% | 91.3% |
| Software company | 100 | 1,000 | 100.0% | 95.9% |
| Supply chain | 100 | 1,000 | 100.0% | 95.4% |
| State human services | 100 | 1,000 | 100.0% | 79.1% |
| Retailer 500 | 500 | 1,000 | 99.3% | 85.4% |
| Retailer 1,000 | 1,000 | 1,000 | 100.0% | 79.1% |
| **All ten catalogs** | | **10,000** | **99.6%** | **90.1%** |

## Results: 10,000 agents

| General internet assistant, 10,000 agents | Requests | Right when Search returns an agent | Right when Search returns no agent |
|---|---|---|---|
| Consensus requests | 329 | 99.6% | 56.6% |
| Non-consensus requests | 671 | 98.4% | 84.8% |
| All requests | 1,000 | 99.0% | 80.0% |

## Results: all 11 catalogs together

| All 11 catalogs | Requests | Right when Search returns an agent | Right when Search returns no agent |
|---|---|---|---|
| Consensus requests | 7,973 | 99.9% | 91.8% |
| Non-consensus requests | 3,027 | 97.5% | 84.7% |
| **All requests** | **11,000** | **99.6%** | **89.2%** |
