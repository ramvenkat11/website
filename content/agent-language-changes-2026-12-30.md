# Agent language and ask changes, 2026-12-30

Written by the agent server (search2o) session on 2026-12-30. Updated the same evening after cloud release 68. These changes are in
agent server 0.22.0 and in the cloud on prod (release 68). They change the syntax of every
agent: an agent written in the old syntax fails validation until it is rewritten.

The cloud's own note on the same changes is in `s2oserver/docs/prompt.txt`.

## 1. Command labels use `_`

A command's label is joined to the command name with `_`. It was `.`.

| Before | Now |
|---|---|
| `api.rates` | `api_rates` |
| `var.inputs` | `var_inputs` |
| `if.found` | `if_found` |
| `ask.trip` | `ask_trip` |

- No command name contains `_`, so the command is the part before the first `_`.
- A label is letters, digits and underscores only.
- A dotted command key fails validation, and the message gives the new spelling.

## 2. `result` is a namespace

`result` was one read-only variable holding the last command's result. It is now a read-only
namespace, like `sys` and `const`, with one entry per command key.

| Command key | Read as |
|---|---|
| `api` | `result.api` |
| `api_rates` | `result.api_rates`, a field as `result.api_rates.rate` |
| `ask` | `result.ask.city` |
| `ask_trip` | `result.ask_trip.city` |
| `llm` | `result.llm` (text), or `result.llm.facts.country` (structured output) |
| `func_lookup` | `result.func_lookup` |
| `parallel` | `result.parallel.<function name>` |
| `parallel_fetch` | `result.parallel_fetch.<function name>` |

Rules:

- Only api, db, llm, func, ask, memory and parallel store a result.
- Bare `result` fails validation. The message says to write `result.<command>`.
- `result['x']` fails validation.
- Each function call has its own results, like local variables. A called function, a tool call
  and a parallel branch do not see the caller's results.
- Reading a result that is not set is a run-time error: the command failed, or it is in a branch
  that did not run. `sys.exists('result', 'api_rates')` tests for it.
- A command that fails leaves no entry, so its onError block cannot read a stale value.
- A command cannot read its own result (in its own fields or its own onError).
- Inside a loop a command overwrites its entry on every pass.
- The same key in two blocks (`api` in `then` and `api` in `else`) is one entry; the latest wins.
- A function's own onError block cannot read the results of the function body.
- func: the result is under the command key (`result.func`, `result.func_lookup`), not under the
  called function's name.
- A prompt's text may now read `result.<command key>`. It was not allowed in prompts before.
- The values are kept when an agent pauses on an ask, so they are there after the answer.

A variable is no longer needed just to keep a result for a later command.

### The error being handled: `result.exc`

- There is no variable called `exc` any more. `exc` is now an ordinary variable name the agent
  may use for itself.
- When a command or a function fails and its onError block runs, the message of that error is
  read as `result.exc`. It is text (the error's message), not an object.
- It exists only while the onError block runs. When the block ends it is removed. To use the
  message later, copy it to a variable inside the block: `"var": {"problem": "{ result.exc }"}`.
- Reading it outside an onError block is a run-time error: "result.exc is not set: it holds the
  error message only while an onError block runs". `sys.exists('result', 'exc')` tests for it.
- To find out afterwards whether a command failed, test the command's own result:
  `sys.exists('result', 'api_rates')` is false when the command failed, because a failed command
  leaves no result. Or set a variable in the onError block.
- An onError block inside another onError block sees its own error; when it ends, the outer
  block sees its own error again.
- A function's onError block reads `result.exc` too. It still cannot read the other results of
  the function body.
- onError blocks exist on the api, db, llm and ask commands and on functions.
- No command key can be `exc`.
- With this, every built-in name is a namespace: `command`, `result`, `sys`, `agent`, `conv`,
  `const`. The only bare names in an expression are the agent's own variables and function
  arguments.
- Pages that mention `exc`: error-handling, variables, functions, commands, python-expressions,
  controlled-execution, ask, var.

## 3. parallel

What changed:

- The same function may not appear twice in one parallel command. Before, a function could be
  repeated by giving it a label (`lookup.2`). A function named with a label in a parallel command
  now fails validation. To run one function twice, define a second function that calls it.
- The functions are named plainly, with no label. Each name maps to that function's arguments.
- The command's result is a dictionary of each function's return value, by function name. It is
  stored under the parallel command's own key and read as `result.parallel.<function name>`, or
  `result.parallel_<label>.<function name>` for a labelled parallel command.
- Each function in the parallel command has its own results. It does not see the caller's
  results or the other functions' results.
- When functions in a parallel command ask, each one's block is keyed by its function name, and
  all the blocks waiting are returned together (see section 7). Keys ending in `.2` no longer
  occur.
- A function in a parallel command that itself runs a parallel command gives a group: a
  dictionary of blocks one level down, under that function's name. It is answered with the same
  nesting.
- A block that is not answered is asked again, with the answered ones kept.

An example, in outline (an agent of this shape was run on the 0.22.0 code; the draft is
`rc22_parallel_ask` in the dev test account, and its text there is the exact syntax):

```json
"main": {"commands": {
    "parallel": {"origin": {}, "dest": {}},
    "output": "{ 'origin=' + result.parallel.origin + ' | dest=' + result.parallel.dest }"
}},
"origin": {"commands": {"ask": { ...one input named city... }, "return": "{ result.ask.city }"}},
"dest":   {"commands": {"ask": { ...one input named city... }, "return": "{ result.ask.city }"}}
```

Both functions ask for `city`. The response carries two blocks, `origin` and `dest`, and the
answers go back as `{"origin": {"city": "Oslo"}, "dest": {"city": "Rome"}}`. Inside each
function the answer is `result.ask.city`; in main the two return values are
`result.parallel.origin` and `result.parallel.dest`.

The example agent `crypto_price` has a second function, `spot_again`, that calls `spot`, because
it used to name `spot` twice in one parallel command.

## 4. memory

- `agentName` is removed. `thisAgentOnly` replaces it: true, false or an expression.
- `limit` must be from 1 to 25.

## 5. Fields that may hold an expression

These fields took only fixed values before:

- ask inputs: `label`, `description`, `options`, `default`
- llm: `timeout`, `maxToolCallLoops`, `streamOutput`
- memory: `limit`
- a function's `description`, and a function argument's `description` (evaluated when the llm's
  tool list is built)

A function's description and an argument's description may read only `agent`, `conv`, `const`
and `sys`. A local variable or an argument there is refused at validation. Before today a
function's description expression was passed through without being checked or compiled.

These stay fixed values: log `level`, api `method`, an ask input's `name`, `type` and `required`,
and llm `outputFormat`. A fixed-value field given plain text where a number or flag is expected is
refused at validation.

## 6. ask inputs

- `label` is 1 to 30 characters and `description` at most 80. Both are enforced on the evaluated
  value, so an expression that gives a longer text fails the command at run time.
- `default` only fills the form. The person is still asked, and a required input still needs an
  answer.
- A chooseMany `default` may be a list of options (`["aa", "cc"]`) or one option. Every other type
  takes text.
- A default that does not fit is dropped and the input is shown with no default: not text, too
  long, not one of the options, a list on an input that is not chooseMany, or any default on a
  password input.
- The values the person sees are evaluated once and stay the same until the question is answered.

## 7. ask in the API (execAgent, validateDraftStream, getConversation)

`askInput` is a dictionary of blocks. Each block is keyed by the function whose run is waiting.

- An agent that asks outside a parallel command: the key is `main`. It was `ask_`.
- In a parallel command: the key is the function's name. Keys ending in `.2` no longer occur.
- Answers go back under the same keys.

```json
"askInput": {"main": {"message": "Which city?", "inputs": [{"name": "city", ...}]}}
"inputs":   {"main": {"city": "Paris"}}
```

```json
"askInput": {"lookup":   {"message": "...", "inputs": [{"name": "city", ...}]},
             "forecast": {"message": "...", "inputs": [{"name": "city", ...}]}}
"inputs":   {"lookup": {"city": "Paris"}, "forecast": {"city": "Oslo"}}
```

Answers sent under `ask_` are ignored and the same question comes back.

## 8. Paths in errors and traces

A command's path uses its key with no quotes: `main.commands.var_inputs`. It was
`main.commands.'var.inputs'`.

## 9. Build with AI

Cloud releases 66, 67 and 68, all on prod by the end of 2026-12-30.

- The feature is named "Build with AI" everywhere in the product and in the schema text. It was
  "Draft with AI" in some places.
- It returns the prompts its llm commands need along with the outline. The editor adds them to
  the draft: the Prompts tab shows a count, and "Undo AI edit" removes the outline and the
  prompts together. The outline no longer carries an "Add a prompt" comment for the developer to
  act on.
- It writes the new syntax.
- It uses only the profiles the draft lists. The developer picks them with the Profiles chip in
  the Build with AI box, before sending. The picker has four groups: LLM, API, Database and MCP.
  The choice is saved on the draft.
- The picker lists only the profiles this agent server can use: a profile that reads a secret
  the server does not have is left out.
- It no longer writes a placeholder profile name (`your_llm_profile`, `llm_profile`) or a comment
  asking the developer to replace one.
- When the request needs a kind of profile the draft does not list, the call is refused and
  nothing is written. The editor shows the message in a red notice under the Build with AI box,
  keeps the typed request, and leaves the draft as it was. The message (release 68):
  "This workflow requires a profile the draft does not include: LLM. Pick one under Profiles,
  then send again." The kinds are LLM, API, DB and MCP, joined by "and" when several are missing.
  Whether an API, database or MCP profile is needed depends on the request, so it is known only
  from the reply.
- An outline is checked before it is returned. One that does not compile is corrected once; if
  it still does not compile, the call fails and no outline is returned. Before this, an outline
  could come back with commands in the wrong place and fail validation.
- With an llm profile on the draft, an ask command the outline gives a profile to names that
  same profile.
- The refusal also carries the missing kinds as data (`error.data.missingProfiles`, for example
  `["api", "llm"]`). The editor uses it to open the profile picker by itself, mark each needed
  kind in amber with "Build with AI needs one of these. Pick one, then send again.", and turn
  the Profiles chip amber. When the account has no profile of that kind it says so instead. The
  marks clear once a profile of that kind is picked.
- When the model's outline still does not compile after the correction, the call fails with a
  message that there was a problem with the model and to try again.
- The profile picker has a search box once there are 9 or more profiles ("Find a profile by name
  or documentation"). Each kind shows its ticked profiles first and up to 5 in total, with
  "Show all N" / "Show fewer". The chip sums up the choice as "a, b +N".
- The website's demo: its build example ("looks up an order ... drafts a status email") needs an
  API or database profile, and the demo gives the draft llm profiles only, so that example is
  refused until the demo passes every kind of profile (noted by the cloud session; s2odemo).

Checked on dev on 2026-12-30 after release 67: eight requests (a tip calculator three times, a
greeting, a translation, a loop with an ask, two llm functions in parallel, a one-sentence
answer) each returned an outline that compiled as generated.

## 10. Effect on existing agents and conversations

- A published agent compiled before this change fails until it is republished in the new syntax.
- A conversation that was waiting on a question before the change cannot be continued.
- An agent published in the old syntax does not always fail. One whose output was `{ result }`
  runs and shows the person the text wrapped as `ResultNamespace(llm='...')`. One that passes
  `result` on to a variable or a prompt fails at run time with "result.<name> is not set".
  The fix in each case is the new form: `result.llm`, `result.ask`, and so on.

## 11. Also in this release, from 2026-12-29

- Every ask input needs a `label`. An input without one fails validation.
- execAgent, getConversation and validateDraftStream return `agentTitle` next to `agentName`,
  and each output carries it. The UI and the skill name the agent by its title.
- A result that paused on an ask has `success` true and `resultCode` `ask`.
- getConversation returns the waiting question (`askInput`), so a reopened conversation shows
  the form again and can be answered.
- validateDraftStream: when the cloud refuses the call, the result is `success` false with
  `resultCode` `mustLogin` or `callFailed` and the cloud's message, as for execAgent.
- An agent's description is 100 to 5,000 characters, checked only when it is published or
  updated. A shorter one is refused with "descriptor (description) must be at least 100
  characters."
- A secret an agent declares is no longer required on every agent server by default. A server
  without it starts, and the agent fails only when it reads that secret there.
- The audit log has 12 new entry types.
- The free level allows 10 drafts per user; the paid level allows 100. Over the limit, creating
  a draft is refused.

## 12. The UI (same day)

Items marked (UI worklog) are taken from the UI session's worklog and were not checked by the
agent server session.

### Editor and ask form

- The editor suggests the command keys that store a result after `result.` in an expression.
- The editor suggests the fields of a function argument: `type`, `description`, `required`.
- For memory it offers `thisAgentOnly`, not `agentName`.
- A dotted command key is marked "Property api.rates is not allowed." in the editor, and a
  validation run says: "Unknown command key: 'api.rates'. A command's label is joined with '_',
  as in 'api_rates'".
- Bare `result` in a validation run: "'result' is a namespace: read a command's result as
  result.<command key>, for example result.api or result.api_rates".
- Ask form: an input's description is help text that stays visible while the person types.
- Ask form: a required choose-one input with no default starts with nothing selected, and an
  empty answer is refused with "Please answer this."
- Ask form: a choose-many input with a list default shows those options ticked.
- Ask form: when functions in a parallel command ask, their blocks are shown together as
  "Question 1 of 2", "Question 2 of 2", and all of them are answered in one submit.
- The published agent schema (`agentschema.json`) lists the commands that store a result
  (`resultCommands`), and names a function argument's definition `FunctionArgDefinitionModel`.
- `result.` offers only the commands of the same function that come before the place being
  typed, including ones inside earlier `if` blocks. (UI worklog)
- `sys.` in an expression offers the built-in sys variables plus the ones enabled for the
  account. (UI worklog)
- Adding a command that the function already has inserts it with a numbered label: `llm_1`,
  `api_2`. (UI worklog)
- The help for `sys.exists` mentions the `result` scope. (UI worklog)

### Running an agent from search (UI worklog)

- "Ask before running" is now the default, in the UI and in the website demo: `search.confirmRun`
  defaults to true, and `search.confirmRun: false` in the UI configuration turns it off. The docs
  page system-management/agent-servers shows `confirmRun: false` as the default, in the example
  and in the table.
- The confirmation reads "Run this agent?" with the agent's title as a chip, and one grey line:
  "Press Enter to run it, or type something else." On a touch screen: "Tap send to run it…".
  There are no Run and Cancel buttons. Enter or Send runs the agent, Esc cancels, typing
  something else drops it.
- The Send button is a round button with an up arrow and no label, grey until there is something
  to send.

### Agents list (UI worklog)

- An agent that is not in the search index has an amber row and an amber "Not indexed" label.

## 13. Other cloud items (from the cloud session's worklog)

- Example agents for new accounts: seven agents (tag `examples`, all on `openai_mini`, sharing
  one conversation prompt named `chat`) are written, published and indexed in the dev test
  account. They are NOT yet given to new accounts. Their API profiles: holidays, rates,
  postcodes, npm, endoflife, coinbase, pubchem. The website's list is `content/default_agents.md`.
  The `crypto_price` example has the extra function `spot_again` (section 3), `currency_conversion`
  uses a default from an expression and `thisAgentOnly`, and `software_support` has an ask with
  product required and version optional.
- Registration sends a welcome email. The getting-started line "No email is sent at this step"
  is wrong.
- The memory command page: the summary Build with AI reads was changed by hand from `agentName`
  to `thisAgentOnly`. The source page needs the same change, or a docs rebuild puts the old
  field back.
- Service accounts (2026-12-29): a service account can no longer change its own role, and its
  logout call is refused with a message to rotate its key or delete it.
- New audit entries (2026-12-29) cover users, service accounts, groups and a profile's groups.

## Where the docs showed the old form when this was written

- 69 docs pages mention `result`.
- 5 pages say "Draft with AI".
- The ask page says a default means the person is not asked; see section 6.
- The Build with AI page describes adding prompts by hand.
- Build with AI reads the command pages as its reference.
