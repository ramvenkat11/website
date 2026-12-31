# Get started

[five numbered steps]


## Create your account

Your license key appears here when you create your account. 

[form: Email, Name, Account name]

I accept the Terms of Service, the Software License and the Privacy Policy

Create account


## Install the agent server

To evaluate Tactet on your own, use your laptop. To share it with your team, use a server your team can reach. Install the agent server, which also serves the UI. It requires Python 3.12 or later:

[terminal]
$ pip install tactet

[collapsed section] Alternatively, install from source

[terminal]
$ git clone https://github.com/tactet-ai/agent-server.git
$ pip install -e agent-server

Requires Node.js 22.18+.

[terminal]
$ git clone https://github.com/tactet-ai/ui.git
$ cd ui && npm install && npm run build
$ cp -R dist ../agent-server/tactet/ui

On Windows, copy the dist folder to the same directory. Any web server can serve the UI instead; see How the UI runs.

[end of collapsed section]


## Run the server

Agents that use OpenAI, Anthropic or Gemini read the vendor’s key from an environment variable: OPENAI_API_KEY, ANTHROPIC_API_KEY or GEMINI_API_KEY. Set one or more of them before you start the server. Local LLMs running on Ollama, vLLM or SGLang do not need a key. Keys can also come from files or from a vault; see Secrets.

[terminal: macOS / Linux; the license key from step 1 is filled in when the account is created on this page]
$ TACTET_LICENSE_KEY=your-license-key tactet

[terminal: Windows PowerShell]
PS> $env:TACTET_LICENSE_KEY="your-license-key"
PS> tactet

The server starts on port 9020. Use --port for another port.

- On your laptop: the UI is at http://127.0.0.1:9020/ui.
- On a shared server: add --host 0.0.0.0 to the command so your team can reach it. The UI is at the server’s address and port, in place of 127.0.0.1:9020.

Agent servers covers the address, the port and TLS.


## Sign in to the UI

Open http://127.0.0.1:9020/ui and click New user / Forgot password on the sign-in dialog. Enter the same email you used to create your account in step 1. Enter the code you receive, choose a password, and sign in.


## Publish and run your first agents

The two examples below the steps use public APIs that need no key, so you can follow the steps before you connect your own systems.

1. Choose an LLM profile. Agents call LLMs through an LLM profile. Use an existing profile or create a new one.

2. Create an API profile. Agents call an API through an API profile, which holds the URL of the API. Create one under Profiles > API. Its documentation tells Build with AI how to call the API.

3. Draft an agent. Open Agents > Drafts and create a draft. Select your LLM profile and your API profile, then describe the agent you want in Build with AI. An agent takes the values it needs from the request with the ask command, and asks the user only for what the request did not say.

4. Validate and publish it. Then add a plain-language description so that search can find the agent.

5. Make a request. Type it in the search box. The matching agent runs and returns an answer.

[example card]

### Public holidays

Profile name: holidays

Profile URL: https://date.nager.at/api/v3

Documentation: Public holidays by country. GET /PublicHolidays/{year}/{countryCode} returns the holidays of that year. countryCode is a two-letter ISO code, for example DE.

Prompt: An agent that lists the public holidays of a country for a year. It needs the country and the year. It calls the holidays API and returns the date and the name of each holiday.

Description: Lists the public holidays of a country for a given year, with the date and the name of each holiday. Use it to plan meetings, travel and deliveries.

Request: Which days are banks shut in Germany?

[example card]

### Currency conversion

Profile name: rates

Profile URL: https://api.frankfurter.dev/v2

Documentation: Currency exchange rates. GET /rate/{base}/{quote} returns the rate from the base currency to the quote currency. Both are three-letter ISO codes, for example USD and EUR.

Prompt: An agent that converts an amount from one currency to another. It needs the amount and the two currencies. It calls the rates API and returns the converted amount and the rate.

Description: Converts an amount of money from one currency to another at the latest exchange rate, and returns the converted amount with the rate that was used.

Request: How much is 250 dollars in euros?

[end of example cards]

Then build agents on your own systems. Each one typically uses one or two of your organization’s systems and handles one use case.

Your setup is complete. You can now add users and build the other agents your team needs. For help, click the docs icon at the top of the UI. To contact us, click the message icon.

The OpenAPI schema is at /openapi.json, Swagger UI is at /docs and ReDoc at /redoc.

[callout]

Tactet is an early‑stage company, and the founder works directly with customers. If you need help designing or building your agents, email ram@tactet.com.
