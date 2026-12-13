# Search

Choosing the right agent is the weak point of every agent harness, and the choice gets worse as the number of agents grows. Tactet solves this problem with search. A request in plain language finds the agent built to handle it, even among thousands of focused agents, using the descriptions that developers write.

## What search returns

Search returns up to three agents, with the best match first, in under a second. It matches by meaning: a request and a description do not need to share any words, or even a language. A user is offered only the agents that the user’s groups allow.

[figure, moved here from the home page on 2026-12-13: the request "Why did I get less money in March?" above a field of fifty agent names that fades out at the bottom. One agent, Pay stubs, is picked. Under it, a small table. Columns: 100 agents, 1,000 agents, 10,000 agents. Row "Recall": 97.2%, 96.2%, 90.7%. Row "Top-1 accuracy": 89.0%, 89.8%, 76.5%. Row "Top-1 with reranking": 96.1%, 94.1%, 87.7%. At the right end, separated by a line, its own block: "< 1 second", "Latency".]

The figure shows a request that finds one agent among many. Under it are the results of our tests with 100, 1,000 and 10,000 agents. Recall is how often the right agent is among those returned, and top-1 accuracy is how often it comes first. Search quality has the full results, and The selection problem explains why the methods that agent harnesses use today do not reach these numbers.

## Reranking puts the right agent first more often

Reranking is part of search, not a separate call. When search returns two or three agents, a reranking model compares the request with the title and the description of each one, and moves the best match to first place.

The last row of the figure shows the effect. With 1,000 agents, the right agent comes first for 94.1% of requests, against 89.8% without reranking. Reranking only changes the order, so recall stays the same.

Reranking adds about 0.15 seconds to a typical search. We currently use Jev for reranking: the request, with the titles and descriptions of the agents found, is sent to that service; see Data privacy. Reranking is off by default, and Search settings shows how to turn it on.

## What a client does with the results

Search only finds the matching agents. The client decides what happens next:

- run the best match at once,
- run a single match at once and offer a choice when there are two or three,
- or always show the matches and let the user choose.

The search call is the same from the Tactet UI, a bot, an agent harness or a custom client. See Search settings.

Search returns each agent with its title. When a client shows the matches, a user or an agent harness chooses among them by title, so the title has to tell the agent apart from similar agents. When a client runs the best match with reranking on, the title matters less, because the reranking model also reads the description. See The title.

## The description is what search matches against

A developer describes each agent in plain language after publishing it. Most major languages are supported. Search indexes that description and matches every request against it. A request such as "Book a trip to New York" matches this one.

[figure: The description of the Travel desk agent. Unchanged.]

A description should be written with the user in mind. It should explain what the agent does for the user. A description that names only the mechanism, such as "calls the travel API and summarizes the JSON", matches poorly because users do not ask for a mechanism. The check that runs when a description is submitted returns it to the developer with an explanation of what to change. When two agents accidentally overlap, a request in their shared area returns both. More precise descriptions separate them. See Describing an agent.

A description is not the request a developer gives to Build with AI. That request is written for the AI that writes the agent, and it says how the agent works: the systems it calls and the steps it takes. A description is written for search, and it says what the agent does for the user, in the words a user would use.

Tags divide an account's agents into pools, such as one for the help desk and another for finance. When no tag is given, every tag is searched.

## How it works

Search builds a semantic index from the description of each agent, and matches each request against that index. With reranking on, a second model then orders the two or three agents found. How matching works has the details.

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
