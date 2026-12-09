# Why search?

Search has to find the right agent for each user request. There can be thousands of agents, because each Tactet agent is focused on a single task. This page explains why Tactet uses a semantic search index to do that, and not keyword search or selection by an LLM.

## Why keyword search does not work

Keyword search matches words rather than interpreting meaning, context, or intent. It can miss relevant results that use synonyms, paraphrases, or related concepts, and return irrelevant results when a word has multiple meanings. For conceptual or natural-language queries, it often has lower recall than semantic search.

Keyword search is built into Claude. Claude's tool search tool uses regex or BM25 to find a tool when there are too many tools to load into the model's context.

## Why selection by an LLM does not scale

A platform can give a model every agent's description and let the model choose. A model understands meaning, but it cannot scale beyond a small number of agents. Independent studies have measured the drop on lists of tools, which a model selects in the same way as agents.

- The LongFuncEval study found that performance drops by up to 85%: "we observe a performance drop of 7% to 85% as the number of tools increases."
- The RAG-MCP study gave the model every tool description, and the model selected the right tool 13.62% of the time.
- The MTU-Bench study reports the same decline as the number of tools increases.

Even for a small set of agents, selection by an LLM spends tokens on the whole list for every request, and typically takes several seconds.

## What Tactet uses

Tactet builds an index on the meaning of each agent's description, and compares each request against this index. [How matching works] describes what a search returns. [Search quality] shows how we test the search and what the tests show.

## Sources

- "RAG-MCP: Mitigating Prompt Bloat in LLM Tool Selection via Retrieval-Augmented Generation", arXiv 2505.03275, 2025. Measures how a model's tool selection falls when the model is given every tool description.
- "LongFuncEval: Measuring the effectiveness of long context models for function calling", arXiv 2505.10570, 2025. Measures the drop in function calling as the number of tools increases.
- "MTU-Bench: A Multi-granularity Tool-Use Benchmark for Large Language Models", arXiv 2410.11710, 2024. Reports declines in tool use as the number of tools increases.

> NOTE, NOT ON THE PAGE. Page created 2026-12-08 (Ram): first page of the docs Search section. The sections on keyword search and selection by an LLM, and the Sources, were moved here from Search quality unchanged. Claude's drafts: the last clause of the lead and the section "What Tactet uses". Links: How matching works -> how-matching-works.html; Search quality -> search-quality.html; tool search tool -> https://platform.claude.com/docs/en/agents-and-tools/tool-use/tool-search-tool; the three studies -> their arXiv pages.
