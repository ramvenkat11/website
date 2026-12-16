# The selection problem

An agent harness has two ways to choose among many tools, skills or agents: the model reads every description, or the model searches the descriptions by keyword. Reading every description costs tokens and time on every request, and both grow with the number of agents. Keyword search misses a request that shares no words with a description. This page describes both methods and what Tactet does instead.

## How agent harnesses choose today

An agent harness, such as Claude Code, has the same task as Tactet: a user makes a request, and one of many tools or skills has to be chosen for it. Harnesses use two methods.

- **The model reads every description.** Claude Code loads the description of every [skill] into the model's context, and the model decides which skill applies. To keep the list small, Claude Code cuts each description at 1,536 characters.
- **The model searches by keyword.** When there are too many tools to load into the context, the harness holds the tool definitions back, and the model searches for the tool it needs. Claude's [tool search tool] has two forms: regex, where the model writes a pattern, and BM25, where the model writes a query in natural language. Both match the words in the names, descriptions and arguments of the tools, and a search returns five tools unless the model asks for more. [Claude Code] turns tool search on by default. [GitHub Copilot CLI] and [Kiro] document a similar search over the names and descriptions of tools.

## Why keyword search does not work

Keyword search matches words rather than interpreting meaning, context, or intent. It can miss relevant results that use synonyms, paraphrases, or related concepts, and return irrelevant results when a word has multiple meanings. For conceptual or natural-language queries, it often has lower recall than semantic search.

A request and a description are both short, and they often share no words. A user asks "Why did I get less money in March?", and the agent that answers is described as showing pay stubs and deductions. A search on words finds nothing in common between the two.

In a harness, the model writes the pattern or the query. The model has to guess the words that the author of each tool used. When it guesses differently, the tool is not found, and the model does not learn that the tool exists.

## What selection by an LLM costs

A platform can give a model every agent's description and let the model choose. We tested this with a premier model, and it chose about as well as Tactet's search; see [Search quality]. But the model has to read the whole catalog of agents for every request.

- **Cost.** At the published prices of the model we tested, one search costs about $0.08 with 100 agents, $0.46 with 1,000 agents and $4.33 with 10,000 agents.
- **Time.** We estimate 3 to 5 seconds for one search with 100 agents and 6 to 10 seconds with 1,000 agents, at the model's lowest thinking effort. A Tactet search takes about 0.35 seconds with up to 1,000 agents and about 0.5 seconds with 10,000.
- **Access.** A user may only be offered the agents that the user's [groups] allow. The application that calls the model has to build the list of agents for each request, and each request is charged at the uncached price.

[Search quality] has the figures behind these numbers.

## What Tactet uses

Tactet builds an index on the meaning of each agent's description, and compares each request against this index. [How matching works] describes what a search returns. [Search quality] shows how we test the search and what the tests show.

## Sources

- Anthropic, [Tool search tool]. Describes the regex and BM25 forms of tool search, what they match and how many tools a search returns.
- Anthropic, [Tool search in Claude Code] and [Skills]. Describe when tool search is on and how skill descriptions are loaded.
- GitHub, [Tool search in Copilot CLI], and Kiro, [Tool Search]. Describe a search over the names and descriptions of tools.

> NOTE, NOT ON THE PAGE. 2026-12-16 (Ram: search returns one agent; "quality: same", so the argument against selection by an LLM is cost, time and access groups, not accuracy). The section "Why selection by an LLM does not scale", its three studies (LongFuncEval, RAG-MCP, MTU-Bench) and the "30 to 50 tools" sentence are removed; "What selection by an LLM costs" replaces it, with figures from content/search_tests2.md. The keyword search section is unchanged. The earlier text and its notes are in content/why-search-old.md.
