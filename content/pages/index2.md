# Home page, version 2 (experiment): html/index2.html

Only the new text is here. The hero heading and figure, the framework section, the architecture section and the enterprise section are copied from index.html without change.

Section order: hero, Focused agents, Framework, Agents run safely, Use from a conversation, Use from an orchestrator, Architecture, Enterprise.

## Hero

Model-neutral agent platform for the enterprise (heading, unchanged)

Have lots of agents, each focused on a single task that can be expressed in a few sentences. The platform finds and runs the right agent for any request.

[figure: the hero figure, unchanged]

## Focused agents, and lots of them

A focused agent does one task, such as checking an order or filing an expense. That is why an organization can have thousands of them, and why semantic search can match each request to the right one.

[figure: the request "Is part 7731 in stock in Berlin?" above a field of fifty agent names that fades out at the bottom. One agent, Inventory, is picked.]

## A complete agent framework with nothing new to learn

(unchanged)

## Agents run safely

Every agent is protected twice: when it is validated, and every time it runs. The controlled runtime is part of the platform, so developers do not build these controls themselves.

[figure: the two small cards from the Controlled runtime page. Validation: Compile, Test run. Run time: Time, Cost, Access.]

## Use agents from a conversation

Users say what they need, in the Tactet UI or in a chat app. Each request is matched to an agent, and agents build on each other in the same conversation without prewiring.

[cards, unchanged: Browser chat, Chat apps]

## Use agents from an orchestrator

An agent harness, or an application of your own, can split a request into parts and run an agent for each part. Every client uses the same two calls: search finds the right agent, and execAgent runs it. An integration token identifies the user.

[cards, unchanged: Agent harness, REST API]

## Stateless agent servers scale horizontally and stay in sync

(unchanged)

## Built for enterprise operations

(unchanged)

> NOTE, NOT ON THE PAGE. Every heading and sentence above that is not marked "unchanged" is a draft by Claude, 2026-12-02, for Ram to rewrite. Home page lines are Ram's.
>
> NOTE, NOT ON THE PAGE. Links on the new text: focused -> docs/introduction/tactet-agents.html; Semantic search -> search.html; controlled runtime -> runtime.html; build on each other -> conversation.html.
>
> NOTE, NOT ON THE PAGE. Dropped from the old "Use agents where you already work" text: "The rest is up to the client." and "A client can run the best match automatically or let the user choose."
>
> NOTE, NOT ON THE PAGE. index2.html is rebuilt from index.html by a script in the session scratchpad; hand edits to index2.html are fine from here on, the script will not be run again unless asked. The page carries a noindex tag and is not in the sitemap or any menu.
>
> NOTE, NOT ON THE PAGE. Hero text is Ram's wording of 2026-12-02 (the core idea). It replaces the three hero lines of index.html. Links: focused -> docs/introduction/tactet-agents.html; finds -> search.html; runs -> runtime.html. Hero links no longer on the page: with AI (demo), development environment, accuracy and scalability (Search quality), conversation, state, reporting.
