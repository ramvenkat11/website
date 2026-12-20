# Search

Choosing the right agent by reading every description has a prohibitive cost. To avoid that cost, an agent harness chooses from a subset that it finds by keyword search. Tactet solves this problem with search. A request in plain language finds the agent built to handle it, even among thousands of focused agents, using the descriptions that developers write.

## What search returns

Search returns the one agent that matches a request, or none, in under a second. It matches by meaning: a request and a description do not need to share any words, or even a language. A user is offered only the agents that the user’s groups allow.

[figure, moved here from the home page on 2026-12-13: the request "Why did I get less money in March?" above a field of fifty agent names that fades out at the bottom. One agent, Pay stubs, is picked. Under it, two numbers: "99.6% right when search returns an agent" and "89.2% right when search says there is no match" (Ram, 2026-12-19: show both numbers). Beside them, on its own: "< 1 second", Latency.]

The figure shows a request that finds one agent among many. Under it is the result of our tests on eleven catalogs of 50 to 10,000 agents, checked against frontier LLMs that receive all the descriptions every time: when search returns an agent, the agent is right for 99.6% of requests, and when search says there is no match, it is right for 89.2%. Search quality has the full results. The selection problem shows what choosing with an LLM costs in tokens and time.

## What a client does with the result

A client runs the agent that search returns, or tells the user that nothing matched. The search call is the same from the Tactet UI, a bot, an agent harness or a client of your own.

The Tactet UI is a reference implementation. Developers and administrators work in it: it is where agents are built, tested and published, and where the account is run. For end users, build a UI of your own, shaped to how your organization uses its agents and carrying your own brand. An AI coding assistant can write it from the agent server’s API; see Build your own UI. Users who reach agents from a chat app or an agent harness need no new UI: each user creates an integration token in the Tactet UI and gives it to the bot or the harness. You can still build a UI for them.

## The description is what search matches against

A developer describes each agent in plain language after publishing it. Most major languages are supported. Search indexes that description and matches every request against it. A request such as "Book a trip to New York" matches this one.

[figure: The description of the Travel desk agent. Unchanged.]

A description should be written with the user in mind. It should explain what the agent does for the user. A description that names only the mechanism, such as "calls the travel API and summarizes the JSON", matches poorly because users do not ask for a mechanism. The check that runs when a description is submitted returns it to the developer with an explanation of what to change. When two agents accidentally overlap, a request in their shared area can go to either of them. More precise descriptions separate them. See Describing an agent.

A description is not the request a developer gives to Build with AI. That request is written for the AI that writes the agent, and it says how the agent works: the systems it calls and the steps it takes. A description is written for search, and it says what the agent does for the user, in the words a user would use.

Tags divide an account's agents into pools, such as one for the help desk and another for finance. When no tag is given, every tag is searched.

## How it works

Search builds a semantic index from the description of each agent, and matches each request against that index. How matching works has the details.

## Ask for something, in your own words

The Chat with agents demo runs in a live Tactet account with 200 agents, from human resources and finance to engineering and sales. Ask for something, and the matched agent runs and answers with mock data.

## Where to read more

The search section of the documentation covers how matching works, describing an agent, tags, search settings, and search quality. The REST API's search call does over the API what the search box does in the UI.

> NOTE, NOT ON THE PAGE. Written 2026-12-02 from Ram's notes in content/newhome.txt and applied the same day to html/search.html and content/pages/search.txt. The page keeps its small "Live demo" label above the demo heading.
>
> NOTE, NOT ON THE PAGE. Removed from the top of the page: the section "What search is not", the annotated search call and response (the top picture), and the paragraph of accuracy figures (89.3%, 95.7%, 88.2%). The page now says that search returns zero to three agents and points to Search quality for the rest.
>
> NOTE, NOT ON THE PAGE. New at the top: the lead, "What search returns" and "What a client does with the results". Sources: docs pages How matching works (when one, two or three, or no agents come back; "under a second") and Search settings (the three client behaviors).
>
> NOTE, NOT ON THE PAGE. Unchanged from "The description is what search matches against" down, except one sentence: "The request above matched this one" referred to the removed picture, so it now names the request ("Book a trip to New York").
>
> NOTE, NOT ON THE PAGE. The top of the page now has no picture. The Travel desk description card is the first figure.
>
> NOTE, NOT ON THE PAGE. Links intended: Search quality (docs/search/search-quality.html), Search settings (docs/search/search-settings.html); existing links on the kept text stay.
>
> NOTE, NOT ON THE PAGE. 2026-12-09 (Ram: "search page must include reranking section… rewrite this page"): new lead that starts from the selection problem; top-1 figures added to "What search returns"; new section "Reranking puts the right agent first more often" (figures from Search quality: 94.1/89.8 at 1,000, 87.7/76.5 at 10,000; 0.15 s); the title paragraph says the title matters less with reranking; "How it works" mentions the second model. The description section, the demo and "Where to read more" are unchanged. Jev is not named (only Data privacy names it).
>
> NOTE, NOT ON THE PAGE. 2026-12-13 (Ram): the search figure moved here from the home page, into "What search returns". The two paragraphs that listed the same numbers in words were rewritten by Claude to explain the figure instead (what recall and top-1 accuracy mean; one reranking pair kept).

> NOTE, NOT ON THE PAGE. 2026-12-14 (Ram: reranking becomes transparent, "it just happens behind the scenes"; search-alone figures disappear): the figure lost its search-alone row and "Top-1 accuracy" is now the figure with reranking; the comparison, the vendor name and "off by default" are gone; the meta description says "puts the right agent first".

> NOTE, NOT ON THE PAGE. 2026-12-16 (Ram: search returns one agent; new tests in content/search_tests2.md). Figure numbers are "as good" plus "better" for the three Retailer catalogs: 77.2+8.2, 74.8+12.0, 75.2+11.8. 2026-12-17: the 10,000-agent catalog is now compared too, so the columns are Retailer 100, Retailer 1,000 and the general internet assistant (86.8%).
