# Home page: html/index.html

Edit this file. Text in [brackets] describes a figure or cards and is not page text.

## Hero

[small line above the title: "A complete platform to build and run focused AI agents"]

# A safe way to open your enterprise systems to AI

Focused agents run your workflows centrally. Any client can find the right agent for a plain-English request and run it in a controlled runtime.

[figure: one card with three marked lines and a drawing. The left card "Skills on every laptop" and the card title "Focused agents, run centrally" were removed (Ram, 2026-12-22).
The card: green check "Agents are model-neutral, repeatable, observable workflows"; green check "Semantic search picks the right agent even among thousands"; green check "Users run only the agents their groups allow". Drawing: three boxes in a row, "Agent harness", "Chat" and "Your own apps" (no chips; the tactet-skill chip was removed, Ram, 2026-12-22), three blue lines that join into one blue arrow labeled "Find and run", down to a box with the dark header "Tactet agent platform" and a field of small shapes labeled "Focused agents", three gray arrows down to three systems: ERP (API), HR (API), CRM (MCP).]

[two buttons under the figure: "Get started free" (links to Get started) and "Try the live demo" (links to the Chat with agents demo)]

> NOTE, NOT ON THE PAGE. 2026-12-17: new hero (Ram's message in content/ui.txt: "Don't expose enterprise APIs and MCP to your agent harness directly. Instead create focused agents that run your business workflows centrally in your organization. A single skill lets the harness find and run the workflow it needs."). Heading and lead are his lines with small wording changes; the figure and its labels are Claude's draft. The scale figure and "An LLM cannot pick..." are gone. Meta description and og:description: first sentence replaced with the new message; title tag, og:title and the social card are unchanged. The page before this change is saved at /private/tmp/claude-501/s/649716813935/scratchpad/index_before_hero_2026-12-17.html. Other sections are not yet adjusted.

> NOTE, NOT ON THE PAGE. 2026-12-22: heading is now "A safe way to open your enterprise systems to AI" ("safe" replaced "secure" at Ram's word the same day; Ram gave the form "A/An X way to … AI … enterprise" and picked this line from three by Claude). Subtitle is Ram's, with the sentence about the single skill removed by him. Right card drawing shows three clients in his order: Agent harness, Chat, Your own apps. Title tag, og:title and the social card are unchanged.

> NOTE, NOT ON THE PAGE. 2026-12-22 (Ram, edited here): second row is now "Skill selection does not scale" against "Semantic search that scales". Ram: no claim of better accuracy; search is only marginally better in his tests. The claim is scale.

> NOTE, NOT ON THE PAGE. 2026-12-22 (later): right line of the second row is now "Search that stays accurate at scale" (Claude's wording of Ram's "Search X", kept short because the search section says the rest). Ram: the search tests are being rejudged, so no figure and no "better than LLMs" here yet.

> NOTE, NOT ON THE PAGE. 2026-12-22: second row of the cards changed (Ram). Left "Skills differ from user to user" -> "Skill selection degrades with scale" (distribution is solved or coming, so the line moved to selection accuracy). Right "A single skill for your entire organization" -> "Built-in search that does not degrade with scale" (his words). Evidence for the left line: RAG-MCP and LongFuncEval papers, measured on tools; to re-read before going live.

> NOTE, NOT ON THE PAGE. 2026-12-22 (latest): heading is now "The secure alternative to laptops improvising business workflows against your APIs". Ram's line ("…from APIs"), ending reworded by Claude. Ram's reason: the previous line, "…giving every laptop access to your APIs", is answered by a gateway alone; improvising is what a gateway leaves open.

> NOTE, NOT ON THE PAGE. 2026-12-22 (later): heading is now "The secure alternative to giving every laptop access to your APIs" (Ram's line; security leads because it is the top enterprise criterion). Lead reworded by Claude to open with focused agents and to drop "securely", which the heading now carries.

> NOTE, NOT ON THE PAGE. 2026-12-22: heading is now Ram's own line, "Why should every user's laptop be improvising your business workflows?" (he did not want "AI rollout" said so explicitly). Lead back to "Run them centrally…".

> NOTE, NOT ON THE PAGE. 2026-12-21 (later): heading changed from "Don't put a copy of your business workflows on every user's laptop" (Ram: preachy) to "An AI rollout is not a thousand laptops improvising in your ERP". Claude's line, built on Ram's direction ("AI rollout does not mean running improvised business workflows that access enterprise systems on every laptop"); Ram: "good for now". Lead changed to open with "Run your business workflows" to fit.

> NOTE, NOT ON THE PAGE. 2026-12-21: hero reworked after Google AI Mode called the old figure a strawman that ignored gateways and OAuth. Ram's brief: the heading is the issue people have, without the word skills and without preaching; problem then solution in two cards, with the agent gateway inside the problem card (a three-card version, without a gateway / with a gateway / Tactet, was tried and merged the same day). Heading and lead (later the same day) are Claude's wording of Ram's statement: "You have set business workflows. Run them centrally, securely and repeatably instead of moving them to every user's laptops. Each user has access to different workflows based on their group"; sending different skills to different users is a maintenance nightmare. The earlier lead was Ram's "Create focused agents that run your business workflows centrally in your organization. A single skill lets the harness find and run the workflow it needs." Card titles, the six marked lines and the workflow skill names (were erp-skill, hr-skill, crm-skill, finance-skill) are Claude's, shown to Ram for review; Old heading: "Don't expose your enterprise systems to an agent harness on every laptop"; old cards: "Exposed" and "Run centrally, monitored and controlled", with four systems (Finance dropped to fit three cards).

## How it works

Each agent is focused on a single business task. Developers build an agent and describe what it does, and search matches requests to that description. Conversations are built into the platform, so agents can build on each other from any client.

[an ordinary subtitle under the heading, one paragraph; links: "focused" to focused-agents.html, "search" to search.html, "build on each other" to conversation.html]

[figure: Developers on the left, Clients on the right, the Tactet agent platform in the middle. Inside the platform box, a field of small shapes with the label "Focused agents".
Left arrows: "Build, validate, publish agents" and "Describe what each agent does" (Travel desk: Arranges flights and hotels for work travel, within company policy. Expenses: Files an expense report and sends it to the manager for approval.)
Right arrows: "Book my trip for Tuesday's meeting in New York" (Travel desk: UA1191 and one hotel night come to $1,240. Book it? Two choices under the question, Book (chosen) and Hold. Travel desk: Booked.) and "Now get me reimbursed." (Expenses: Filed $1,240 for the New York trip. Sent to your manager.) The amount and the city are highlighted in the answers.]

> NOTE, NOT ON THE PAGE. 2026-12-12: the hero was split in two (Ram). Headline "Thousands of AI agents that work as one" is Claude's line, accepted by Ram. The lead under it, the labels in the scale figure, and the source line are Claude's drafts, built from Ram's paragraph in content/ui.txt. The subtitle under "How it works" carries the meaning of the old hero's lines and the definition of a focused agent (Ram: as a subtitle, not selling; the "Create a few today" line is dropped). Numbers: "30 to 50 tools" is Anthropic's documentation as quoted on the docs page Why search; the percentages are the "Right agent in the result" column of the Test results table on the docs page Search quality (ranges cover the catalogs of that size). Links: Anthropic's documentation -> docs/search/why-search.html; our search tests -> docs/search/search-quality.html. The page already has a later section titled "How the platform works"; one of the two titles is to change. Title tag and og:title unchanged (the tagline); meta description and og:description follow the new hero.

## Create agents with AI-assisted development

A development environment is built into the platform. Explain the agentic workflow of a single task, and interactively build a focused agent with AI. An agent is written in the built-in agent framework. The framework is a simple JSON structure with Python expressions and 20 built-in commands. This fixed structure is what makes AI dependable at writing an agent: an LLM fills it in the same way it fills in a tool call. Try the Build with AI demo.

> NOTE, NOT ON THE PAGE. 2026-12-21 (Ram): the sentence "This fixed structure is what makes AI dependable…" answers the objection to JSON with Python in strings. The principle is Ram's; the wording is Claude's.

[figure, titled "An agent is defined in JSON with Python expressions.": the JSONC outline of an agent beside the 20 commands in nine groups. Notes beside the outline, as full sentences: "An agent is a set of functions." "Execution starts at the main function." "Commands run in the order declared." "A Python expression is limited to your allowlist." "Another function is called from main." On phones the notes shorten to: Agent, Function, Commands in order, Called from main.]

## Search finds the right agent among thousands

Built-in search gives every client one way to reach every agent. A request returns the one agent built to handle it, in under a second. When none matches, search says so, and the request can be rephrased.

[link: "search" to search.html]

[figure, about 760px wide: two cards side by side, stacked on phones. Left card: the request "Why did I get less money in March?", a blue arrow labeled "Search", a stack of four agents (Benefits, Pay stubs, Expenses, Payroll setup) in which "Pay stubs" is lit with a check and the others are dimmed, then "99.6%" (right when search returns an agent). Right card: the request "Order lunch for Friday's offsite", the same arrow, a stack (Travel desk, Expenses, Meeting rooms, dimmed) with a dashed row "No matching agent" in place of a pick, then "89.2%" (right when search says there is no match). Under both cards: "< 1 second" (for each search). Last line: "Checked against frontier LLMs that read every description · 11 catalogs · 11,000 requests · Search quality" (link to docs/search/search-quality.html).]

> NOTE, NOT ON THE PAGE. 2026-12-22: the wide dot-field figure was replaced with the two-outcome figure (Ram: the old one was unnecessarily wide and only said there are many agents). Concept, agent names and the no-match request "Order lunch for Friday's offsite" are Claude's drafts. The page before this change is saved at /private/tmp/claude-501/s/649716813935/scratchpad/index_before_search_figure_2026-12-22.html.

> NOTE, NOT ON THE PAGE. 2026-12-19 (Ram: bring the search section back after the framework section; "come back with an amazing section that steals the show"). Heading, subtitle and figure are Claude's draft. Numbers are from the docs page Search quality. Backgrounds after it were swapped so sections alternate. The page before this change is saved at /private/tmp/claude-501/s/649716813935/scratchpad/index_before_search_section_2026-12-19.html.

## How it fits in your organization

Your agents run in a stateless agent server in your organization. The agent server uses the Tactet cloud service for state, search and reports. The agent server is source-available and free. You pay only for the cloud service.

[figure: the architecture diagram. Your organization (four client tiles; the box "Agent server" with "Standalone or cluster" under its name; enterprise systems; local LLMs), the box "Tactet cloud service" (State · Search · Reports) and external LLMs. The tiles: Browser (dark, with "Developers" inside the box; links to the UI docs); Agent harness ("Claude Code · Codex", chip tactet-skill); Chat apps ("Slack · Teams", chip Bot); Your own UI/apps (links to Build your own UI, no chip). The chip "REST API" sits on the top edge of the Agent server box, where the lines from all four tiles arrive. No group labels above the tiles. "Your own application" is gone (Ram, 2026-12-18). The subtitle has no links.]

## Built for enterprise operations

### Security & privacy

Secrets live in your vault. Requests, conversations and memories are encrypted by default. End‑to‑end encryption is optional. See Data privacy.

### Access control

Built-in authentication and single sign-on. Service accounts for bots and scripts. Five roles, from user to owner. Groups decide which agents each user can find and run.

### Change control

Agents are versioned. An audit log records every change. Agent servers stay in sync. Profiles and prompts live outside the agent code.

### Model neutrality

Bring your own keys. GPT, Claude, Gemini, Ollama, vLLM, SGLang and compatible LLMs are supported out of the box. Others need a small adapter class.

### Observability

Every agent run is recorded. Reports show agent performance, errors, LLM cost and usage. Drill down to the version and the command that failed.

### Integration

Integrate at three levels: through the REST API, with hooks that run your code at the platform's decision points, or from Python expressions inside an agent.

> NOTE, NOT ON THE PAGE. Whose words. Ram's: the hero heading and hero text; the framework, architecture and enterprise sections (copied from index.html); "with higher accuracy and scalability than an LLM". Section 2 ("Lots of agents work as a single application") is Ram's wording from content/newhome.txt, 2026-12-02. Claude's drafts, for Ram to rewrite: the headings and text of "Agents run safely", "Use agents from a conversation" and "Use agents from an orchestrator".
>
> NOTE, NOT ON THE PAGE. Hero figure: the middle box says "Agents" where index.html says "Thousands of agents" (Ram, 2026-12-02); nothing else in the box changed. The "Live demo" link under the hero figure is removed. The "Live demo" link under the framework figure is still there.
>
> NOTE, NOT ON THE PAGE. Links. Hero: focused -> docs/introduction/tactet-agents.html; finds -> search.html; runs -> runtime.html. Section 2: focused -> docs/introduction/tactet-agents.html; search -> search.html; high accuracy -> docs/search/search-quality.html. Agents run safely: controlled runtime -> runtime.html. Conversation: build on each other -> conversation.html. Unchanged sections keep their links.
>
> NOTE, NOT ON THE PAGE. Dropped from the old "Use agents where you already work" text: "The rest is up to the client." and "A client can run the best match automatically or let the user choose."
>
> NOTE, NOT ON THE PAGE. index2.html carries a noindex tag and is in no menu or sitemap. Its new styles are inside the page. It sits in html/, which is what a deploy uploads.
>
> NOTE, NOT ON THE PAGE. Section 3 (framework) text is Ram's wording of 2026-12-02. Links: AI -> demo-build.html (the live demo, as Ram asked); development environment -> development.html. The figure title is now "An agent is defined in JSON with Python expressions". There is no separate Live demo line. Heading unchanged.
>
> NOTE, NOT ON THE PAGE. Section 3 heading and text are Ram's wording from content/newhome.txt (2026-12-02). "self-explanatory" is Claude's word for Ram's X ("obvious, intuitive, what they do is straightforward"); other candidates: "that do what their names say", "straightforward". Links: interactively with AI -> demo-build.html; development environment -> development.html; 20 commands -> docs/commands/index.html.
>
> NOTE, NOT ON THE PAGE. Section 4 redone on 2026-12-02 to say concrete things (Ram: "too blah"). Text and figure are Claude's drafts. Facts: eval is refused because the allowlist does not name it; x.__class__ is refused by the compiler; 60 s and $1.00 are the default limits of a new draft (Account limits). Links: Unsafe Python -> docs/agent-definition/python-expressions.html; code written by an LLM -> docs/llm/code-from-llm.html; time and cost limits -> docs/runtime/time-and-cost-bounds.html; profiles -> docs/profiles/overview.html; Controlled runtime -> runtime.html.
>
> NOTE, NOT ON THE PAGE. Section 2 is about search only (Ram, 2026-12-02), so that it does not repeat the hero. Heading, sentence and the three figures are Claude's drafts. Sources: 95.7% and 88.2% are "Right agent in the result" on the Search quality page; "under a second" is the settled speed claim; "without calling an LLM" is from the Focused agents vs skills page. Links: Search -> search.html; high recall -> docs/search/search-quality.html (in the sentence; there is no link under the figure). The sentence about focused agents being predictable like a program is no longer on the page.
>
> NOTE, NOT ON THE PAGE. Section 4 heading and text are Ram's wording from content/newhome2.txt (2026-12-02), with grammar fixes only. The figure is unchanged from Claude's concrete version. The text has no links; the "Controlled runtime" link is under the figure.
>
> NOTE, NOT ON THE PAGE. Recall figures (2026-12-02): 1,000 agents = Fifty business areas (95.7%); 10,000 agents = general internet assistant (88.2%). For 100 agents the Search quality page has three catalogs: software company 97.8%, large corporation 96.1%, retailer 96.0%. The page uses the lowest, 96.0%. Ram to confirm which to show.
>
> NOTE, NOT ON THE PAGE. Section 4 heading and text follow Ram's edit in content/newhome2.txt (2026-12-02). "Agent runs" -> "Agents run"; "as in dev" -> "as in development". "runs" links to runtime.html, as Ram bracketed it; the link under the figure is removed. The figure (validation and run time cards) stays, per his note that those images can show what happens.
>
> NOTE, NOT ON THE PAGE. Section 5 rebuilt on 2026-12-02 from Ram's brief in content/newhome2.txt: one section in three parts (conversations, agent harness, REST API) in place of the two "use" sections. The heading is Ram's from index.html. All other text and the conversation figure are Claude's drafts. The trip example follows the Conversation page (Travel desk, Reimbursements, $1,240); the follow-up request "Now get it paid back." shares no word with "Reimbursements". Harness facts are from the Focused agents vs skills page (search at no token cost; credentials stay on the agent server). Dropped: "An integration token identifies the user."
>
> NOTE, NOT ON THE PAGE. The three paragraphs of section 5 are Ram's wording from content/newhome2.txt (2026-12-02), with grammar fixes only: the harness line was one sentence with a dash and "less maintenance"; it is now two sentences ending "needs less maintenance", and "scales with agents" became "scales with the number of agents".
>
> NOTE, NOT ON THE PAGE. Harness line links, each to its part of the Focused agents vs skills page: "scales with the number of agents" -> harness.html#accuracy; "more cost-effective" -> harness.html#cost; "more secure" -> harness.html#security; "needs less maintenance" -> harness.html#maintenance. The anchors #cost and #maintenance were added to html/harness.html for this (no visible change there).
>
> NOTE, NOT ON THE PAGE. The harness and REST API cards carry a small icon before the title, like the cards in "Built for enterprise operations" (Ram, 2026-12-02). The large drawings are gone.
>
> NOTE, NOT ON THE PAGE. Harness line is now Ram's "It scales, is more cost-effective, is more secure, and is more stable." Links: scales -> harness.html#accuracy; more cost-effective -> #cost; more secure -> #security; more stable -> #stability (the heading on that page is now "Security and stability").
>
> NOTE, NOT ON THE PAGE. Section 6 heading and text are Ram's wording from content/newhome2.txt (2026-12-02), grammar only. Links: three parts -> docs/introduction/parts-of-the-system.html (the link the old text had on "stateless"); stays in sync -> docs/runtime/overview.html#how-a-change-reaches-every-agent-server, the Runtime sync docs page (Ram's choice; the same link the old text had). The old second paragraph (a run starts from a snapshot; a change takes effect on the next run) and its link to the Runtime sync docs page are gone. The figure is unchanged.
>
> NOTE, NOT ON THE PAGE. Section 6 text is version 2 of three that Claude offered from Ram's draft (2026-12-02): two parts, not three, because the UI is static files that the agent server serves and the browser runs. Only "stays in sync" is linked (Runtime sync docs page). "two parts" is not linked: the docs page "Parts of the system" still says three, and Ram will fix the docs later. Still saying three parts: About, the docs page, and the aria-label of the same figure on index.html.
>
> NOTE, NOT ON THE PAGE. 2026-12-02: the "two parts" text (version 2) was reverted at Ram's request; section 6 is back to the three-parts text while he drafts a new version in content/newhome2.txt. The note above about version 2 is history.
>
> NOTE, NOT ON THE PAGE. Section 6 text is now version C (Ram, 2026-12-02), cut from his seven-sentence draft. One link (the encryption sentence was removed; the Security & privacy card in the next section covers it): latest settings -> docs/runtime/overview.html#how-a-change-reaches-every-agent-server. The figure's aria-label says two parts again.
>
> NOTE, NOT ON THE PAGE. Polish pass, 2026-12-02. (1) Section subtitles use the hero text style: brighter, 16px, medium weight, links in ink. (2) Claude changed the hero figure's second request without asking; Ram objected and it was reverted the same day. The hero follow-up is "Buy 18 more." again. (3) Meta description and og:description now cover the whole page: "Tactet is a model-neutral agent platform for the enterprise. Have lots of agents, each focused on a single task. Semantic search finds the right agent for any request, and the platform runs it safely, with a built-in development environment and enterprise controls."
>
> NOTE, NOT ON THE PAGE. 2026-12-03: this file is now the text of the home page, html/index.html (index2.html was promoted on 2026-12-02; the old home is backed up at content/home_before_2026-12-02.html). Hero opener changed by Ram to "Create lots of agents with AI"; "with AI" links to demo-build.html. The meta description follows.
>
> NOTE, NOT ON THE PAGE. Hero and search examples changed on 2026-12-03 to agents from the demo (inventory, purchase_orders, payslips), with Ram's chosen requests. In the live demo "How many 7731s are in stock at each warehouse?" and "Why did I get less money in March?" are single matches; "Buy 18 more." puts Purchase orders third. Short agent names, short descriptions (first clause of the demo descriptions) and the two answers are Claude's drafts.
>
> NOTE, NOT ON THE PAGE. 2026-12-03: search figures in the section 2 picture follow the new Search quality data (search configuration change on the server): 100 agents = the retailer, 95.9% and 87.2% (the same catalog as before; the large corporation is now the lowest of the 100-agent catalogs for recall, 94.8%, with 88.9% first); 1,000 agents = 95.7% and 89.2%; 10,000 agents = 88.1% and 73.0%. Earlier notes above quote the old figures.
>
> NOTE, NOT ON THE PAGE. 2026-12-03: hero first request changed to "What is our inventory of 7731s?". After the search configuration change, "How many 7731s are in stock at each warehouse?" returned two agents in the live demo; the new request is a single match (3 of 3 runs after the change). Seven other wordings returned three agents. "Buy 18 more." is unchanged (Purchase orders third of four).
>
> NOTE, NOT ON THE PAGE. 2026-12-03: hero example replaced. Ram: a request cannot use the agent's name or match its keywords, and it must be a single match. No inventory wording met both (about 30 tried). The new pair uses the demo agents onboarding and hardware_requests: "I start on Monday. What do I need to do?" and "I will also need a computer." were each a single match in the live demo in 4 of 4 runs, and the second answer used "Monday" from the first. Agent names, short descriptions and the two answers are Claude's drafts. Earlier notes about Inventory and Purchase orders describe the replaced example.

> NOTE, NOT ON THE PAGE. Section 4, validation card: the four row labels are Ram's wording from content/newhome.txt (2026-12-03). Ticks and crosses unchanged.

> NOTE, NOT ON THE PAGE. Hero, last sentence "Agents work together in a conversation." is Ram's (2026-12-03); "conversation" links to conversation.html. It repeats the heading of the first part of section 5 on purpose.

> NOTE, NOT ON THE PAGE. Agent harness part: text rewritten on 2026-12-09 for people who use a harness such as Claude Code (draft B of the last round, chosen by Ram). The text has no links; the "Focused agents vs skills" link under the card stays.

> NOTE, NOT ON THE PAGE. Section 5 heading "Orchestrate agents from a conversation, an agent harness or your own code" chosen by Ram on 2026-12-04 (was "Use agents from a chat, an agent harness or your own code"). The harness card heading is "Agent harness" again.

> NOTE, NOT ON THE PAGE. Section 5 heading shortened to "Orchestrate from a conversation, a harness or your own code" (Ram, 2026-12-04) so that it fits on one line.

> NOTE, NOT ON THE PAGE. Section 5, first card heading is "Conversation" (Ram, 2026-12-04; was "Agents work together in a conversation", which the hero now says).

> NOTE, NOT ON THE PAGE. Conversation card, first sentence is now "Conversations are built into the platform." (option 1, chosen by Ram on 2026-12-04; replaces "Users chat with multiple agents in a conversation.").

> NOTE, NOT ON THE PAGE. REST API card: the link under the card goes to docs/rest-api/writing-an-orchestrator.html since 2026-12-04 (Ram); it went to the REST API overview. The link text is still "REST API".

> NOTE, NOT ON THE PAGE. Section 5 cards, 2026-12-04 (later): the harness card text and the third card ("Create your own", link text "Writing an orchestrator") are Ram's wording from content/newhome.txt; "cam" corrected to "can". The harness card link is unchanged.

> NOTE, NOT ON THE PAGE. 2026-12-04: hero example is Inventory then Purchase orders again (Ram approved). Rule now: the right agent must be the first match, several matches are fine, and a request shares no keyword with the agent's title or description. Live demo: "How many 7731s does Berlin have on the shelf?" -> inventory first of three (17 of 17 runs); "Buy more from Acme." -> purchase_orders first of four (3 of 3), and the PO took item 7731 and Berlin from the conversation. Descriptions and answers are Claude's drafts, approved by Ram. The note of 2026-12-03 above describes the replaced Onboarding example.
>
> NOTE, NOT ON THE PAGE. Section "An agent backbone for your enterprise" (2026-12-09): the concept is Ram's (Tactet is the backbone; everything that reaches it is thin). Heading, subtitle and the own-application text are Ram's edits; the subtitle has no link. Conversation: "and a chat window only displays them" and "The agents are written separately, and the conversation connects them" are Claude's, written without negatives as Ram asked. The section stays in its place, after search.

> NOTE, NOT ON THE PAGE. 2026-12-13 (Ram): the section "Search matches each request to the agent built to handle it" was removed from the home page; the hero and "How it works" carry search. Its figure moved to the Search page. The section backgrounds after it were swapped so they still alternate.

> NOTE, NOT ON THE PAGE. 2026-12-13 (Ram): the old sections "An agent backbone for your enterprise" (Conversation text, Browser chat and Chat apps cards, Agent harness and Your own application cards) and "Platform architecture" were merged into one section with the backbone title, a new subtitle (Claude draft) and the architecture figure with two client tiles renamed. The old two sections were removed at his word.
