# The selection problem

Choosing the right tool, skill or subagent is the weak point of every agent harness, and the choice gets worse as their number grows. Harnesses such as Claude Code work around this in two ways: the model reads every description, or the model searches the descriptions by keyword. Neither holds up as the number grows. This page describes those methods, shows where they fail, and explains how Tactet's search solves the problem among thousands of focused agents.

## How agent harnesses choose today

An agent harness, such as Claude Code, has the same task as Tactet: a user makes a request, and one of many tools or skills has to be chosen for it. Harnesses use two methods.

- **The model reads every description.** Claude Code loads the description of every [skill] into the model's context, and the model decides which skill applies. To keep the list small, Claude Code cuts each description at 1,536 characters.
- **The model searches by keyword.** When there are too many tools to load into the context, the harness holds the tool definitions back, and the model searches for the tool it needs. Claude's [tool search tool] has two forms: regex, where the model writes a pattern, and BM25, where the model writes a query in natural language. Both match the words in the names, descriptions and arguments of the tools, and a search returns five tools unless the model asks for more. [Claude Code] turns tool search on by default. [GitHub Copilot CLI] and [Kiro] document a similar search over the names and descriptions of tools.

Anthropic's documentation gives the reason for tool search: Claude's ability to pick the right tool degrades once there are more than 30 to 50 tools.

Both methods fail as the number of tools, skills or agents grows. The next two sections explain why.

## Why keyword search does not work

Keyword search matches words rather than interpreting meaning, context, or intent. It can miss relevant results that use synonyms, paraphrases, or related concepts, and return irrelevant results when a word has multiple meanings. For conceptual or natural-language queries, it often has lower recall than semantic search.

A request and a description are both short, and they often share no words. A user asks "Why did I get less money in March?", and the agent that answers is described as showing pay stubs and deductions. A search on words finds nothing in common between the two.

In a harness, the model writes the pattern or the query. The model has to guess the words that the author of each tool used. When it guesses differently, the tool is not found, and the model does not learn that the tool exists.

## Why selection by an LLM does not scale

A platform can give a model every agent's description and let the model choose. A model understands meaning, but it cannot scale beyond a small number of agents. Independent studies have measured the drop on lists of tools, which a model selects in the same way as agents.

- The LongFuncEval study found that performance drops by up to 85%: "we observe a performance drop of 7% to 85% as the number of tools increases."
- The RAG-MCP study gave the model every tool description, and the model selected the right tool 13.62% of the time.
- The MTU-Bench study reports the same decline as the number of tools increases.

Even for a small set of agents, selection by an LLM spends tokens on the whole list for every request, and typically takes several seconds.

## What Tactet uses

Tactet builds an index on the meaning of each agent's description, and compares each request against this index. [How matching works] describes what a search returns. [Search quality] shows how we test the search and what the tests show.

## Sources

- Anthropic, Tool search tool. Describes the regex and BM25 forms of tool search, what they match and how many tools a search returns.
- Anthropic, Tool search in Claude Code and Skills. Describe when tool search is on and how skill descriptions are loaded.
- GitHub, Tool search in Copilot CLI, and Kiro, Tool Search. Describe a search over the names and descriptions of tools.
- "RAG-MCP: Mitigating Prompt Bloat in LLM Tool Selection via Retrieval-Augmented Generation", arXiv 2505.03275, 2025. Measures how a model's tool selection falls when the model is given every tool description.
- "LongFuncEval: Measuring the effectiveness of long context models for function calling", arXiv 2505.10570, 2025. Measures the drop in function calling as the number of tools increases.
- "MTU-Bench: A Multi-granularity Tool-Use Benchmark for Large Language Models", arXiv 2410.11710, 2024. Reports declines in tool use as the number of tools increases.

> NOTE, NOT ON THE PAGE. Page created 2026-12-08 (Ram): first page of the docs Search section. The sections on keyword search and selection by an LLM, and the Sources, were moved here from Search quality unchanged. Claude's drafts: the last clause of the lead and the section "What Tactet uses". Links: How matching works -> how-matching-works.html; Search quality -> search-quality.html; tool search tool -> https://platform.claude.com/docs/en/agents-and-tools/tool-use/tool-search-tool; the three studies -> their arXiv pages.
>
> NOTE, NOT ON THE PAGE. Section "How agent harnesses choose today" added 2026-12-09 (Ram: establish the problems with the current approach first). Facts read that day from the vendors' documentation: tool search tool (regex and BM25; both search tool names, descriptions, argument names and argument descriptions; five results by default; "degrades once you exceed 30-50 available tools") -> https://platform.claude.com/docs/en/agents-and-tools/tool-use/tool-search-tool; Claude Code tool search on by default, "matches queries against tool names and descriptions" -> https://code.claude.com/docs/en/agent-sdk/tool-search; skills: "skill descriptions are loaded into context", listing text cut at 1,536 characters -> https://code.claude.com/docs/en/skills; Copilot CLI -> https://docs.github.com/en/copilot/concepts/agents/copilot-cli/tool-search; Kiro -> https://kiro.dev/docs/mcp/tool-search/. Copilot CLI and Kiro do not name their search method, so the page says only "a similar search over the names and descriptions". The payslips example and the paragraph on the model guessing words are Claude's drafts.
>
> NOTE, NOT ON THE PAGE. 2026-12-09: page title changed from "Why search?" to "The selection problem" (Ram); the file name why-search.html is unchanged. The intro is a merge of two drafts Ram liked parts of; it opens with the selection problem in harnesses.
