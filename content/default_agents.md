# Five candidate default agents

Written 2026-12-29. Five small agents that a new account could start with. Each one calls a public API that needs no key.

## Status

- Every API below answered a test call on 2026-12-29.
- None of the five agents has been built yet. The prompts, descriptions and requests are drafts and have not been run through Build with AI or search.
- Before these ship as defaults, read each API's terms of use. Every new account would call these free services.

## What the five have in common

- **One API profile each.** An agent calls an API through an API profile, and a new account has none. Default agents need five default API profiles as well.
- **A minimal profile.** Each API takes its inputs in the path, so the profile needs only a name, a URL and a doc. The other profile settings keep their defaults.
- **Not found.** The `api` command does not check the status code. Each prompt therefore says what to answer when the API finds nothing.
- **Search.** No request below repeats a word from the description of its agent. The five agents cover five different subjects.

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

## 4. Company lookup

| | |
|---|---|
| Agent name | `company_lookup` |
| Title | Company lookup by LEI |
| Profile name | `lei` |
| Profile URL | `https://api.gleif.org/api/v1` |
| Profile doc | Legal entity records from GLEIF. GET /lei-records/{lei} returns the record of the entity with that 20-character LEI, with its legal name and legal address. |
| Inputs | LEI |

**Prompt.** An agent that looks up a company by its LEI. It needs the LEI. It calls the lei API and returns the legal name and the legal address of the company. If the API returns no record, it says that the LEI was not found.

**Description.** Looks up a company by its Legal Entity Identifier (LEI) and returns the legal name of the company, its registered address and the country where it is based.

**Request.** Who is HWUPKR0MPOU8FGXBT394?

**Test call.** `/lei-records/HWUPKR0MPOU8FGXBT394` returned the record of Apple Inc. An unknown LEI returned status 404.

**Limit.** The agent takes an LEI, not a company name. Searching GLEIF by name needs query parameters, so the profile would also have to allow commands to add them.

## 5. Package version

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

**Test call.** `/react/latest` returned a record of about 2 KB with the version number, the description and the license. I did not test an unknown package name.

## APIs tried and dropped

| API | Why it was dropped |
|---|---|
| EU VAT number check (VIES) | The test call returned a "too many requests" error for Germany. |
| REST Countries | Its v3.1 version now returns a deprecation error. |
| Free Dictionary API | Refused the test call with status 403. |
| Wikipedia page summary | Refuses calls that do not send an identifying User-Agent header. |
| Open Library, book by ISBN | Works, but answers with a redirect. I do not know whether the `api` command follows redirects. |
| PyPI package record | Works, but one record was 190 KB, which is too much to pass to an LLM. |
| Weather forecast (Open-Meteo) | Needs query parameters and a second call to turn a city into coordinates. |

## If these become defaults

- The seeded configuration would gain five API profiles and five published agents, each with its description indexed for search. That work belongs to the s2oserver project.
- Get started step 5 could then begin with "Make a request", and the two example cards on that page could go.
