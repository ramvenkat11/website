# Site consistency review

2026-12-02. Covers the home page and every web page under `html/` except the docs: the five feature pages, Why us, About, Pricing, Getting started, the four demo pages and the 404 page. I read the visible text of each page, plus the title and meta description. The four legal pages were checked only for menu and product names; their body text is legal wording and is left out.

Nothing was changed. Each item says what differs, where, and how I would fix it. Home page lines are yours, so where the home page is one side of a difference, the fix is written for the other page unless noted.

Items are ordered by how much a visitor would notice.

---

## A. Content: pages say different things

### A1. "Hundreds" of agents on About, "thousands" everywhere else
- Home figure: "Thousands of agents". Harness page: "There can be thousands of workflows".
- About: "This is what lets hundreds of independent agents work as one system".

Fix: change About to "thousands".

### A2. The demo page says two matches; search returns up to three
- Search page: "Zero, one, two or three agents".
- Chat with agents demo: "A single match runs at once. Two matches are shown, and you choose."

Fix: "A single match runs at once. Two or three matches are shown, and you choose." (If the demo really shows at most two, leave it and tell me.)

### A3. The home page's main search claim is not on the Semantic search page
- Home hero: "with higher accuracy and scalability than an LLM".
- Semantic search page: no accuracy figure, no catalog size, nothing about scaling. It says only "A search takes under a second."
- The Focused agents vs skills page carries the figures (89.3%, 95.7%, 88.2% at 10,000 agents).

A visitor who clicks "semantic search" in the hero lands on a page that does not back the sentence they just read.

Fix: add one short paragraph to the Semantic search page with the same three figures the harness page uses, and a link to Search quality. Reuse the harness wording so the two pages match.

### A4. How agents are written: three descriptions
- Home: "a simple JSON structure with Python expressions".
- Development: "a simple JSON structure with Python expressions", then "written in JSONC (JSON with comments)".
- About: "Agent language. Developers write agents in structured JSONC".
- Demo agents page: "the platform and agent language capabilities".

"Agent language" appears only on About and the demo agents page. Everywhere else it is the "agent definition".

Fix: About becomes "Agent definition. An agent is a simple JSON structure with Python expressions. Build with AI writes it, and developers refine, validate and publish it." Demo agents page: "the capabilities of the platform".

### A5. Build with AI is missing from About and Why us
- Home hero: "Developers create focused agents with AI".
- About: "Developers write agents in structured JSONC and publish them".
- Why us: "Developers build, validate and publish agents from one place, in about ten minutes for a first agent."

The headline feature of the home page is not mentioned on the two pages that summarize the product.

Fix: covered on About by A4. On Why us: "Development environment. Build with AI writes the agent. Developers refine, validate and publish it from one place."


### A6. "About ten minutes for a first agent" is said once
Only Why us makes this claim. Getting started, the home page and the development page do not.

Fix: drop it (the A5 rewrite does), or, if it is a claim you want, say it on Getting started too. Consistently say in minutes (not 10)

### A7. "Focused agents" is used on two pages only
- Home hero: "focused agents". Harness page title: "Focused agents vs skills".
- Harness body after the second paragraph: "Tactet agent" throughout.
- About: "Each agent handles a single task". Why us: link "What a Tactet agent is, and is not". Development page: never says "focused".

Fix: keep "Tactet agent" in the harness body, where it is being set against a skill. Add "focused" once on About ("Each focused agent handles a single task") and once in the development lead. No other change.

### A8. "Routing" on Why us and About; "semantic search" everywhere else
- Why us: "Built‑in routing and conversations." The page never says "semantic search".
- About: "with no routing to wire by hand".

Fix: Why us becomes "Semantic search and conversations." About is fine: there "routing" names what the customer avoids building.

### A9. What the organization runs
- Home: "Run one agent server or several in a load-balanced cluster."
- About: "Administrators run only stateless agent servers, which also serve the UI".
- Why us: "Your organization runs only a stateless agent server and the UI, both of which can be installed from the source." under the heading "Maintenance".
- Pricing: "Both run in your organization."

Two points: About says the agent server serves the UI, Why us lists them as two things to run; and "Maintenance" is the wrong heading for a paragraph about deployment (About calls the same content "Deployment").

Fix: Why us heading becomes "Deployment", and the sentence becomes "Your organization runs only stateless agent servers, which also serve the UI."
Add: There is no dependency to any other systems like databases or ... (Does this warrant "maintenance"?)

### A10. "Open beta" appears once
Pricing: "Tactet is in open beta." No other page says beta. Why us and the Pricing meta description say only "currently free".

Fix: your call on whether the word stays. If it stays, Why us "Try it" should say it too; if not, Pricing becomes "Create an account, install the agent server and start using it."

Why us can say try it for free. 

### A11. Getting started promises three different end points
- Menu: "Get started". Title tag: "Getting started". H1: "From sign-up to your first search".
- Last step heading: "Publish and run your first agents".
- Meta description: "build your first agent".

Fix: see C1 for the title. Then make the meta description match the steps: "Create your account, install the agent server with pip, run it with your license key, and publish your first agents."

### A12. Meta descriptions that still open with a removed heading (already reported)
- Conversation: "Conversations let agents build on each other."
- Development: "Tactet is a complete agent framework with nothing new to learn."

Fix: Conversation starts at "In Tactet, an agent does not call another agent directly." Development starts at "An agent is a simple JSON structure…".

---

## B. Terms: one thing, several names

### B1. Plain English / natural language / plain language
- Home hero: "describe each agent in plain English". Home figure: "Describe agents in English".
- Search: "in natural language (most major languages)" and "written in plain language".
- Development and Getting started: "plain language".
- About: "natural language".

The home page says English; the search page says most major languages. Both are true, but a careful reader sees a difference.

Fix: use "plain language" on Search, Development, Getting started and About. Keep "(most major languages)" once on the Search page. Home stays as you wrote it.

### B2. LLM / model
- Home, Runtime, Conversation, About, Pricing: "LLM".
- Development: "model" thirteen times ("has a model write the answer", "A function can be a tool for the model"), "LLM" three times.
- Self-hosted: home figure "Local LLMs", Getting started "Self-hosted models", harness "a model that you host".

Fix: on Development, "model" becomes "LLM" wherever it means the thing an `llm` command calls. On the harness page leave "model" where it means the harness's own model; that contrast is useful there. Getting started: "Local LLMs running on Ollama, vLLM or SGLang".

### B3. Code editor / agent editor
- Home and Development: "schema‑aware code editor".
- Demo pages: "Build with AI is part of the agent editor", "trace and validation are part of the agent editor".
- Docs menu: "Agent editor".

Fix: needs your decision on the product name. If it is "agent editor", the home and development pages would say "schema‑aware agent editor"; if "code editor", the two demo pages change.

It should be agent editor. 

### B4. Tactet skill / tactet‑skill
- Home card: "with tactet‑skill". Home architecture figure: "tactet-skill".
- Harness, Conversation, Why us: "the Tactet skill".

Fix: none needed if the home page means the repository name on purpose. Otherwise the home card becomes "with the Tactet skill".

### B5. Run / execution
- Home, Why us, About: "Every agent run is recorded".
- Pricing: "execution records". Development: "execution trace". Publish step: "makes it ready to execute".

Fix: Pricing "run records"; Development "the trace". The docs section name "Agent execution" is outside this review.

### B6. LLM cost / LLM token cost
- Home, Runtime, Harness: "LLM cost". About: "the LLM token cost".

Fix: About becomes "the LLM cost".

### B7. Smaller spelling differences
| Term | Variants | Fix |
|---|---|---|
| help desk | Search: "help desk"; Development: "helpdesk" (text, not the profile name) | "help desk" in prose |
| Human-in-the-loop | Conversation callout: "Human in the loop" | hyphenate, as in the commands figure |
| source-available | Why us and the Pricing figure: "source available" | "source-available" before a noun; leave it after "is" |
| sign-up | Why us: "No signup." | "No sign-up." |
| chat apps | Home card: "Chat apps"; About: "chat applications" | About: "chat apps" |
| docs / documentation | "in the docs" (Runtime), "in the documentation" (Conversation, Harness, Search) | "documentation" in prose; "Docs" stays as the menu word |
| your environment | "in your own environment" (Runtime, About), "in your organization" (Pricing) | leave; Pricing matches its own figure |

### B8. "Agent's meta"
Development: "the text of each prompt is in the agent’s meta". No other page uses "meta". The demo page says "The prompts are edited with the draft, on its Prompts tab", and the home page says "Profiles and prompts live outside the agent".

Fix: "the text of each prompt is kept with the agent, outside its definition."

### B9. "Dunders"
Runtime: "Validation rejects dunders and other dangerous constructs." Home and Development say "cannot use unsafe Python".

Fix: "Validation rejects unsafe Python."

---

## C. Structure and naming

### C1. Title, menu entry and heading do not match on five pages
You set the rule for the feature pages: a plain title, the same words in the menu, nothing above it. These pages do not follow it yet.

| Page | Menu | Label above | H1 |
|---|---|---|---|
| Why us | Why us | Why Tactet | A complete agent platform, built for production |
| About | About | About | One system to build, run and use AI agents |
| Getting started | Get started | none | From sign-up to your first search |
| Build with AI demo | Build with AI | none | Describe an agent and AI will build it |
| Trace demo | Trace an agent run | none | Trace an agent as it runs |

Fix: Why us: H1 "Why Tactet", menu "Why Tactet", no label; the current H1 line becomes the first sentence. About: H1 "About", no label; "One system to build, run and use AI agents" becomes the first sentence. Getting started: H1 "Get started". Demo pages: H1 "Build with AI" and "Trace an agent run". Chat with agents already matches.

### C2. Platform / framework / system
- Home H1 and footer: "agent platform". Home section 2: "agent framework".
- Why us H1: "A complete agent platform". About H1: "One system". Why us table: "One platform to build, run and use agents".

Fix: "framework" stays as the home section 2 word for what developers write in. About's "One system to build, run and use AI agents" becomes "One platform to build, run and use agents", which matches the Why us table and drops the only "AI agents" on the site.

### C3. Demo names
- Menu: "Build with AI", "Chat with agents", "Trace an agent run".
- Title tags: "Build with AI demo", "Chat with agents demo", "Trace demo".
- In text: "the Build with AI demo", "The Trace demo", "The Chat with agents demo".
- Home: two links "Live demo", one link "Demo: Chat with agents".

Fix: name the third one "Trace an agent run demo" in its title tag and on the development page. On the home page the Browser chat card link could read "Live demo" like the other two; that line is yours.

### C4. Section labels above headings
The page-level labels are gone, but section-level ones remain unevenly:
- Search and Conversation: "Live demo" above the demo section.
- Runtime: "Every agent server" above one section of six.
- Development: "Development environment" and "Agent definition" above two sections of five.

Fix: remove the Runtime one (its heading already says "on every server"). Keep "Live demo" on Search and Conversation, since it marks the same kind of section on both. On Development either label all sections or none; I would remove both.

### C5. Closing section
Development, Runtime, Search and Conversation end with "Where to read more". Harness ends with "Get started", which is also the menu name of another page.

Fix: rename the harness section "Where to read more".

### C6. Names of docs pages in text
- Lower case: "See describing an agent." (Search), "See compile rules." (Runtime), "The controlled execution page".
- Capitalized: "See How agents build on each other." (Conversation), "See Time and cost limits in the docs." (Runtime).
- Different from the docs title: "How agents build on each other" (docs: "Agents building on each other"), "Agreeing on names" (docs heading: "Agree on names").

Fix: after "See", use the docs page's own title, capitalized as in the docs. Inside a sentence ("The search section covers how matching works, describing an agent, tags…") lower case is fine.

---

## D. Voice and style

### D1. Who is addressed
- Home hero, Search, Runtime, Conversation: third person ("Developers", "users", "a developer").
- Development: mixes both. "Developers refine it" and "A draft is private to the developer who created it", then "where you are typing", "your account", "the execution trace that you read".
- Home section 2: "an allowlist that you create". Home section 3 heading: "Use agents where you already work".
- Why us, Pricing, Getting started: "you" throughout, which suits them.

Fix: on Development, pick third person, as on the other feature pages: "where the developer is typing", "the profiles and prompts of the account", "the trace that a developer reads". The home lines are yours.

Just use third person everywhere. 

### D2. Paragraph length
- Harness and Why us: a bold lead-in and two to four sentences per paragraph.
- Runtime: "Guardrails limit what an expression can do…" is eight sentences on five subjects. "The time limit is…" is nine sentences. "What leaves the agent server" is five sentences in one block.
- Conversation: "A naming scheme can be short…" is one long sentence with four examples.

Fix: on Runtime, split the two long paragraphs with bold lead-ins, the way the harness page does: **Guardrails.** **Profiles.** **Connection pools.** **Hooks.** **Versions.** and **Time limit.** **LLM cost limit.** **Defaults.** No wording change, only breaks.

### D3. Semicolons
Runtime and Development use four each ("the agent never sees them; …", "An agent does not talk to other agents; by design, …"). The home page, Search, Harness and Why us use none.

Fix: make each one two sentences.

### D4. Heading styles
Three styles are mixed, sometimes on one page:
- Labels: "Accuracy and cost", "Security and maintenance", "What the runtime holds".
- Full statements: "Stateless agent servers scale horizontally and stay in sync", "An agent is a JSON structure with Python expressions", "A change is live on the next agent run, on every server".
- Slogans: "Anthropic recommends a script. Tactet centralizes it." "Agree on names". "Ask for something, in your own words".

The slogan on the harness page is the same style as the runtime title you called cheesy.

Fix: harness heading becomes "Skill instructions, skill scripts and Tactet agents". The rest can stay: statements suit sections that make one point, labels suit sections that group several.

Yes, after this, we will do a separate effort on removing chessy claims. 

### D5. Contractions
One on the whole site. About: "Users don’t pick an agent from a catalog. They just make a request."

Fix: "Users do not pick an agent from a catalog. They make a request."

### D6. "We"
Pricing, About (Consulting) and Getting started use "we" for the company, which fits. The harness page uses it twice in the middle of a third-person page: "We test the search and publish the results" and "We keep improving search and publish new results as we have them."

Fix: "Tactet tests the search and publishes the results". The second sentence could go; it is a promise, not a fact about the product.

---

## E. Checked and consistent

- Menu and footer are identical on every page, including the legal pages.
- "200 agents" in the demo: same number on all five pages that mention it.
- "State, search and reporting" for the cloud service: Home, About, Why us agree.
- Pricing facts: free agent server and UI, shared cloud service currently free, paid service expected early 2027 at $40 per user per month. Pricing and Why us agree.
- Search results: "zero, one, two or three" (Search), and the harness figures match the published results.
- "Under a second" appears once and nothing contradicts it.
- "An agent does not call another agent": Runtime, Conversation and the home hero agree.
- Supported LLMs: Home, Development and Getting started list the same six.
- "search" and "execAgent" as the two client calls: Home, Search, Conversation and Harness agree.
- No page says Search2o.
