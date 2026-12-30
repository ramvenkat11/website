# Seven candidate default agents

Written 2026-12-29, extended 2026-12-30. Seven small agents that a new account could start with. Each one calls a public API that needs no key.

## Status

- Every API below answered a test call on 2026-12-29 or 2026-12-30.
- None of the seven agents has been built yet. The prompts, descriptions and requests are drafts and have not been run through Build with AI or search.
- Before these ship as defaults, read each API's terms of use. Every new account would call these free services.

## What the seven have in common

- **One API profile each.** An agent calls an API through an API profile, and a new account has none. Default agents need seven default API profiles as well.
- **A minimal profile.** Each API takes its inputs in the path, so the profile needs only a name, a URL and a doc. The other profile settings keep their defaults.
- **Not found.** The `api` command does not check the status code. Each prompt therefore says what to answer when the API finds nothing.
- **Search.** No request below repeats a word from the description of its agent. The seven agents cover seven different subjects.
- **Inputs people know.** Every agent takes a name, a place or a number that the user already has. No agent needs a code or an ID that the user must look up first.
- **Limits.** Each API has no stated call limit or a high one; see the table near the end.

## 1. Public holidays

| | |
|---|---|
| Agent name | `public_holidays` |
| Title | Public holidays |
| Profile name | `holidays` |
| Profile URL | `https://date.nager.at/api/v3` |
| Profile doc | Public holidays by country. GET /PublicHolidays/{year}/{countryCode} returns the holidays of that year. countryCode is a two-letter ISO code, for example DE. |
| Inputs | country, year |

**Prompt.** An agent that lists the public holidays of a country for a year. It needs the country and the year. It calls the holidays API and returns the date and the name of each holiday. If the API returns no holidays, it says that the country was not found.

**Description.** Lists the public holidays of a country for a given year, with the date and the name of each holiday. Use it to plan meetings, travel and deliveries.

**Request.** Which days are banks shut in Germany?

The request leaves out the year, so the agent asks for it.

**Test call.** `/PublicHolidays/2027/DE` returned a list of holidays. An unknown country code returned status 404.

## 2. Currency conversion

| | |
|---|---|
| Agent name | `currency_conversion` |
| Title | Currency conversion |
| Profile name | `rates` |
| Profile URL | `https://api.frankfurter.dev/v2` |
| Profile doc | Currency exchange rates. GET /rate/{base}/{quote} returns the rate from the base currency to the quote currency. Both are three-letter ISO codes, for example USD and EUR. |
| Inputs | amount, source currency, target currency |

**Prompt.** An agent that converts an amount from one currency to another. It needs the amount and the two currencies. It calls the rates API and returns the converted amount and the rate. If the API returns no rate, it says that the currency was not found.

**Description.** Converts an amount of money from one currency to another at the latest exchange rate, and returns the converted amount with the rate that was used.

**Request.** How much is 250 dollars in euros?

**Test call.** `/rate/USD/EUR` returned one rate with its date. An unknown currency returned status 422.

## 3. Postal code lookup

| | |
|---|---|
| Agent name | `postal_code_lookup` |
| Title | Postal code lookup |
| Profile name | `postcodes` |
| Profile URL | `https://api.zippopotam.us` |
| Profile doc | Places by postal code. GET /{country}/{postalCode} returns the place name and the state of a postal code. country is a two-letter ISO code in lower case, for example us. |
| Inputs | postal code, country |

**Prompt.** An agent that finds the place a postal code belongs to. It needs the postal code and the country. It calls the postcodes API and returns the place name and the state. If the API returns an empty result, it says that the postal code was not found.

**Description.** Finds the city and the state or region that a postal code belongs to, in the United States, Germany and many other countries.

**Request.** Where is 90210?

The request leaves out the country, so the agent asks for it.

**Test call.** `/us/90210` returned Beverly Hills, California, and `/de/10115` returned Berlin. An unknown code returned status 404 with an empty object.

## 4. npm package version

| | |
|---|---|
| Agent name | `package_version` |
| Title | npm package version |
| Profile name | `npm` |
| Profile URL | `https://registry.npmjs.org` |
| Profile doc | The npm registry. GET /{package}/latest returns the latest published version of a package, with its version number, description and license. |
| Inputs | package name |

**Prompt.** An agent that reports the latest version of an npm package. It needs the package name. It calls the npm API and returns the version number, the description and the license. If the API returns no version, it says that the package was not found.

**Description.** Reports the latest published version of an npm package, with a one-line summary of what the package does and its license.

**Request.** What is the newest release of react?

**Test call.** `/react/latest` returned a record of about 2 KB with the version number, the description and the license. An unknown package returned status 404.

## 5. Software support dates

| | |
|---|---|
| Agent name | `software_support` |
| Title | Software support dates |
| Profile name | `endoflife` |
| Profile URL | `https://endoflife.date/api` |
| Profile doc | Support dates of software products from endoflife.date. GET /{product}/{version}.json returns the release date, the end-of-support date (eol) and the latest patch release of one version. product is a lower-case name such as python, nodejs, ubuntu or postgresql. version is the release line, for example 3.9. GET /{product}.json returns every version of the product. |
| Inputs | product, version |

**Prompt.** An agent that tells whether a version of a software product is still supported. It needs the product and the version. It calls the endoflife API and returns the date when support ends, whether that date has passed, and the latest patch release. If the API does not return JSON, it says that the product or the version was not found.

**Description.** Tells whether a version of a software product, such as Python, Node.js or Ubuntu, is still supported, and gives the date when its support ends and its latest patch release.

**Request.** Can we keep running PostgreSQL 13?

**Test call.** `/python/3.9.json` and `/postgresql/13.json` each returned one small record. An unknown product returned status 404 with an HTML page, not JSON.

## 6. Crypto price

| | |
|---|---|
| Agent name | `crypto_price` |
| Title | Crypto price |
| Profile name | `coinbase` |
| Profile URL | `https://api.coinbase.com/v2` |
| Profile doc | Spot prices from Coinbase. GET /prices/{base}-{currency}/spot returns the current price of one unit of the base asset in the currency. base is a ticker symbol such as BTC, ETH or SOL. currency is a three-letter ISO code such as USD, EUR or GBP. |
| Inputs | coin, currency |

**Prompt.** An agent that gives the current price of a cryptocurrency. It needs the coin and the currency to price it in. It calls the coinbase API and returns the price. If the API returns an error, it says that the coin or the currency was not found.

**Description.** Gives the current market price of a cryptocurrency such as Bitcoin or Ether, in US dollars, euros or another national currency.

**Request.** What is one Solana worth in pounds?

**Test call.** `/prices/BTC-USD/spot` and `/prices/SOL-GBP/spot` each returned one price. An unknown symbol returned status 404 with an error message.

## 7. Chemical compound facts

| | |
|---|---|
| Agent name | `compound_facts` |
| Title | Chemical compound facts |
| Profile name | `pubchem` |
| Profile URL | `https://pubchem.ncbi.nlm.nih.gov/rest/pug` |
| Profile doc | Chemical compounds from PubChem. GET /compound/name/{name}/property/MolecularFormula,MolecularWeight,IUPACName/JSON returns the molecular formula, the molecular weight and the IUPAC name of the compound with that common name. |
| Inputs | compound name |

**Prompt.** An agent that gives the basic facts of a chemical compound. It needs the name of the compound. It calls the pubchem API and returns the molecular formula, the molecular weight and the IUPAC name. If the API returns a fault, it says that the compound was not found.

**Description.** Gives the molecular formula, the molecular weight and the systematic chemical name of a chemical compound, looked up by its common name.

**Request.** What is caffeine made of?

**Test call.** The call for aspirin returned C9H8O4, and the call for caffeine returned C8H10N4O2. An unknown name returned status 404 with a fault message.

## Call limits

Limits are per calling address. Calls come from each customer's own agent server, so every customer gets the full allowance. Only the header checks were made; the other entries are from memory of each API's documentation and need confirming on the API's site.

| API | Limit |
|---|---|
| Nager.Date | None stated; none in the response headers |
| Frankfurter | Its documentation says there are no usage caps |
| Zippopotam | None stated; none in the response headers |
| npm registry | None stated for normal use |
| endoflife.date | None stated; the API is static files |
| Coinbase | About 10,000 calls an hour |
| PubChem | 5 calls a second |

## APIs tried and dropped

| API | Why it was dropped |
|---|---|
| EU VAT number check (VIES) | The test call returned a "too many requests" error for Germany. |
| REST Countries | Its v3.1 version now returns a deprecation error. |
| Free Dictionary API | Refused the test call with status 403. |
| Wikipedia page summary | Refuses calls that do not send an identifying User-Agent header. |
| Open Library, book by ISBN | Works, but answers with a redirect. I do not know whether the `api` command follows redirects. |
| PyPI package record | Works, but one record was 190 KB, which is too much to pass to an LLM. |
| Company lookup by LEI (GLEIF) | Works, but the user must already have the 20-character LEI. Dropped 2026-12-30. |
| Research paper by DOI (Crossref), drug lookup (RxNav), TV shows (TVmaze), Nobel laureates | Work, but each needs a code or an ID as input. |
| GitHub repository facts | 60 calls an hour without a key. |
| IP address location (ipapi.co) | About 1,000 calls a day on the free tier. |
| Ruby gem version (RubyGems), Homebrew formula | Work, but left out by Ram on 2026-12-30. |
| UK postcode lookup (postcodes.io), Polish zloty rate | Work, but repeat the postal code and currency agents for one country. |
| Weather forecast (Open-Meteo) | Needs query parameters and a second call to turn a city into coordinates. |

## If these become defaults

- The seeded configuration would gain seven API profiles and seven published agents, each with its description indexed for search. That work belongs to the s2oserver project.
- Get started step 5 could then begin with "Make a request", and the two example cards on that page could go.
