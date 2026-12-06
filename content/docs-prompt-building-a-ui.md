# Prompt for the website docs: how the UI uses the generated Orval client

Written 2026-12-06 from the Tactet UI repository, against agent server 0.14.3 and Orval 8.28.1.

Page: `docsrc/gui/building-a-ui-with-an-ai-assistant.html`.

The page tells a reader to give an assistant the OpenAPI schema and the UI source. It does not say how the UI turns the schema into typed code, so a reader building their own UI cannot reuse that part. The sections below add it. Everything here was checked against the UI source. The config, the fetcher and the first example were generated and type-checked in a scratch project.

Sections 1 to 4 are new, placed after "What to give the assistant". Sections 5 and 6 are additions to the two existing sections. The markup follows the page; change it to fit. The code blocks use `lang="ts"` and `lang="js"`; use whatever the site's `x-code` supports.

## Facts the sections rest on

- The public UI repository holds the generated files (`src/orval/tactet.ts`, `src/orval/tactet.schemas.ts`) and the schema they came from (`src/schema/openapi.json`). It does not hold the Orval config, and `orval` is not among its dev dependencies. A reader who wants to regenerate has to add both. Section 2 gives them.
- The first lines of `src/orval/tactet.ts` carry the schema version the files were generated from (`OpenAPI spec version: 0.14.3`).
- `tactet.ts` has one async function per endpoint, named after the last part of the path, and one function that returns the path: `/api/exec/search` is `search()` and `getSearchUrl()`.
- Every generated function sends a POST with a JSON body, takes the endpoint's request model, and resolves to the endpoint's response model. An endpoint without a request body takes no argument (`getUserProfile()`, `logout()`).
- Every call goes through one function, the fetcher (`src/shared/orvalFetcher.ts` in the UI). It adds the server's base address, sends the session cookie (`credentials: "include"`), applies a timeout, and turns a failure to reach the server into `{ success: false, error: { message } }`. A generated function therefore never throws. On status 401 the fetcher tells the application that the session ended, and the application shows the sign-in form.
- The generated `execAgent()` reads the whole body before it returns, so the UI does not use it for a streamed run. It calls `fetch` itself with the path from `getExecAgentUrl()` and a body typed as `ExecuteAgentModel`, and reads the response line by line (`src/shared/useJsonStream.ts`, `src/shared/ndjsonStream.ts`). The lines of a stream are not in the OpenAPI schema, so the UI declares that one type by hand, built from the generated `ContentPartApi` and `ExecAgentResponseModel`.
- The UI's rule is that request and response types come only from the generated files. It does not redeclare them.
- The generated code iterates over `Headers`, so a TypeScript project needs `DOM.Iterable` in `lib`.
- Search returns up to three agents, best match first, and an empty list when none match. A search request is 8 to 10,000 characters.

## 1. New section: how the Tactet UI calls the server

```html
<h2>How the Tactet UI calls the server</h2>
<p>
  The Tactet UI does not write its REST calls by hand. It generates them from the OpenAPI schema
  with <a href="https://orval.dev">Orval</a>, and your UI can do the same.
</p>
<div class="tablewrap">
  <table class="fields">
    <thead>
      <tr>
        <th>File in the UI repository</th>
        <th>Contents</th>
      </tr>
    </thead>
    <tbody>
      <tr>
        <td><code>src/schema/openapi.json</code></td>
        <td>The schema, saved from the agent server as it is.</td>
      </tr>
      <tr>
        <td><code>src/orval/tactet.schemas.ts</code></td>
        <td>One TypeScript type for every request and response model in the schema.</td>
      </tr>
      <tr>
        <td><code>src/orval/tactet.ts</code></td>
        <td>
          One function for every endpoint, and one function that returns the endpoint&rsquo;s path.
        </td>
      </tr>
      <tr>
        <td><code>src/shared/orvalFetcher.ts</code></td>
        <td>The fetcher: the single function every generated call goes through.</td>
      </tr>
    </tbody>
  </table>
</div>
<p>
  A function has the name of the last part of its path. <code>/api/exec/search</code> is
  <code>search()</code>, and <code>getSearchUrl()</code> returns the path. A function takes the
  request model of its endpoint and returns the response model, so the compiler rejects a field the
  endpoint does not declare.
</p>
<x-code lang="ts" title="Search, then run the best match">
  import { search, execAgent } from "./api/tactet"; import type { ExecuteAgentModel } from
  "./api/tactet.schemas"; async function ask(request: string, convid?: string) { const found = await
  search({ request }); if (!found.success) return found.error?.message; const agents =
  found.searchResults ?? []; if (agents.length === 0) return "No agent covers this request."; const
  body: ExecuteAgentModel = { agentName: agents[0].agentName, inputs: { request }, ...(convid ? {
  convid } : {}), }; const run = await execAgent(body); if (!run.success) return run.error?.message;
  return run; }
</x-code>
<p>
  The generated functions do not throw. A response always has <code>success</code>, and a call that
  could not reach the server comes back as <code>success: false</code> with a message, in the same
  shape as an error from the server. The code that calls a function checks one field and never needs
  a <code>try</code>.
</p>
```

## 2. New section: generating the client for your own UI

```html
<h2>Generating the client for your own UI</h2>
<p>There are two ways to get the generated client.</p>
<ul>
  <li>
    <strong>Copy it.</strong> Take <code>src/orval/tactet.ts</code> and
    <code>src/orval/tactet.schemas.ts</code> from the UI repository. The first lines of
    <code>tactet.ts</code> name the schema version they were generated from. Use this when that
    version is the version of your agent server.
  </li>
  <li>
    <strong>Generate it.</strong> Run Orval on the schema of your own agent server. The UI
    repository holds the generated files but not the Orval configuration, so add the two files
    below.
  </li>
</ul>
<x-code lang="bash">
  $ npm install --save-dev orval $ curl http://127.0.0.1:9020/openapi.json > openapi.json $ npx
  orval
</x-code>
<x-code lang="js" title="orval.config.mjs">
  import { defineConfig } from "orval"; export default defineConfig({ tactet: { input: { target:
  "./openapi.json" }, output: { target: "./src/api/tactet.ts", client: "fetch", mode: "split",
  override: { mutator: { path: "./src/api/fetcher.ts", name: "fetcher" }, fetch: {
  includeHttpResponseReturnType: false }, }, }, }, });
</x-code>
<p>
  The fetcher is yours to write. Orval calls it with the path and the options of <code>fetch</code>,
  and expects the parsed response. This one is sufficient to start from:
</p>
<x-code lang="ts" title="src/api/fetcher.ts">
  const BASE = ""; export async function fetcher&lt;T&gt;(url: string, options: RequestInit = {}):
  Promise&lt;T&gt; { const failed = (message: string) =&gt; ({ success: false, error: { message } })
  as T; try { const res = await fetch(BASE + url, { ...options, credentials: "include" }); const
  text = await res.text(); if (res.status === 401) window.dispatchEvent(new
  Event("tactet:signed-out")); return text ? (JSON.parse(text) as T) : ({ success: res.ok } as T); }
  catch { return failed("Could not reach the agent server."); } }
</x-code>
<p>
  <code>BASE</code> is the address of the agent server, and it is empty when the UI is served from
  the same origin. <code>credentials: "include"</code> sends the session cookie. The event on status
  401 is where your UI shows its sign-in form. The fetcher of the Tactet UI also applies a timeout
  and passes on a signal that cancels the call.
</p>
<p>
  Run <code>npx orval</code> again each time the agent server is upgraded. The compiler then points
  at every call that the new schema changed. Orval writes TypeScript. In a TypeScript project, the
  <code>lib</code> setting needs <code>DOM.Iterable</code>. A UI in another language can use an
  OpenAPI generator for that language on the same schema.
</p>
```

## 3. New section: the functions a chat page uses

```html
<h2>The functions a chat page uses</h2>
<div class="tablewrap">
  <table class="fields">
    <thead>
      <tr>
        <th>Step</th>
        <th>Function</th>
        <th>Request and response types</th>
      </tr>
    </thead>
    <tbody>
      <tr>
        <td>Read the account name and the sign-in methods, before sign-in</td>
        <td><code>getAccountName()</code></td>
        <td><code>AccountNameResponseModel</code></td>
      </tr>
      <tr>
        <td>Sign in</td>
        <td><code>login()</code></td>
        <td><code>LoginModel</code>, <code>LoginResponseModel</code></td>
      </tr>
      <tr>
        <td>Find out whether there is a session</td>
        <td><code>getUserProfile()</code></td>
        <td><code>UserProfileResponseModel</code></td>
      </tr>
      <tr>
        <td>Find agents for a request</td>
        <td><code>search()</code></td>
        <td>
          <code>SearchModel</code>, <code>SearchResponseModel</code>, <code>AgentTitleModel</code>
        </td>
      </tr>
      <tr>
        <td>Run an agent</td>
        <td><code>execAgent()</code>, or <code>getExecAgentUrl()</code> for a streamed run</td>
        <td>
          <code>ExecuteAgentModel</code>, <code>ExecAgentResponseModel</code>,
          <code>ContentPartApi</code>
        </td>
      </tr>
      <tr>
        <td>List conversations</td>
        <td><code>getPinnedConversations()</code>, <code>getUnpinnedConversations()</code></td>
        <td>
          <code>PinnedConversationsResponseModel</code>,
          <code>UnpinnedConversationsResponseModel</code>
        </td>
      </tr>
      <tr>
        <td>Open a conversation</td>
        <td><code>getConversation()</code></td>
        <td><code>ConversationRequestModel</code>, <code>GetConversationResponseModel</code></td>
      </tr>
      <tr>
        <td>Rename, pin, delete</td>
        <td>
          <code>setConversationTitle()</code>, <code>setPinned()</code>,
          <code>deleteConversation()</code>
        </td>
        <td><code>BaseResponseModel</code></td>
      </tr>
      <tr>
        <td>Sign out</td>
        <td><code>logout()</code></td>
        <td><code>BaseResponseModel</code></td>
      </tr>
    </tbody>
  </table>
</div>
<p>
  When the page loads, the Tactet UI calls <code>getAccountName()</code> and then
  <code>getUserProfile()</code>. A profile means the user is signed in. No profile means the sign-in
  form is shown. Search returns up to three agents with the best match first, and an empty list when
  no agent matches.
</p>
```

## 4. New section: streaming with the generated types

```html
<h2>Streaming with the generated types</h2>
<p>
  The generated <code>execAgent()</code> waits for the whole response, so it does not suit a
  streamed run. For a stream, the Tactet UI calls <code>fetch</code> itself. It keeps the generated
  path and the generated request type, so the body is still checked by the compiler.
</p>
<x-code lang="ts" title="A streamed run">
  import { getExecAgentUrl } from "./api/tactet"; import type { ContentPartApi,
  ExecAgentResponseModel, ExecuteAgentModel } from "./api/tactet.schemas"; type Line = | { type:
  "progress"; value: string } | { type: "data"; value: ContentPartApi } | { type: "agent"; value:
  ExecAgentResponseModel } | { type: "noop" } | { type: "end" }; async function run(body:
  ExecuteAgentModel, onLine: (line: Line) =&gt; void, signal: AbortSignal) { const res = await
  fetch(BASE + getExecAgentUrl(), { method: "POST", credentials: "include", headers: {
  "content-type": "application/json" }, body: JSON.stringify({ ...body, stream: true }), signal, });
  const reader = res.body!.getReader(); const decoder = new TextDecoder(); let buffer = ""; for (;;)
  { const { value, done } = await reader.read(); if (done) break; buffer += decoder.decode(value, {
  stream: true }); let end: number; while ((end = buffer.indexOf("\n")) !== -1) { const text =
  buffer.slice(0, end).trim(); buffer = buffer.slice(end + 1); if (text) onLine(JSON.parse(text) as
  Line); } } }
</x-code>
<p>
  The lines of a stream are not models in the OpenAPI schema, so <code>Line</code> is the one type
  you declare by hand. Its parts are generated types: a <code>data</code> line carries a
  <code>ContentPartApi</code>, and the <code>agent</code> line carries an
  <code>ExecAgentResponseModel</code> with <code>resultCode</code>, <code>convid</code> and
  <code>askInput</code>. A response that is not a stream, such as status 401 or 422, has an ordinary
  JSON body with <code>error.message</code>. Aborting the signal closes the connection, which stops
  the agent. See <a href="../rest-api/streaming.html">Streaming</a> for every line type.
</p>
<p>
  In the UI repository, this code is in <code>src/shared/ndjsonStream.ts</code> and
  <code>src/shared/useJsonStream.ts</code>, and the search page that uses it is
  <code>src/modules/SearchConversationModule.tsx</code>.
</p>
```

## 5. Additions to "Instructions to start from"

Add these lines to the instruction block, after the first paragraph of it:

```text
  - Call the server only through the generated functions in src/api/tactet.ts. Take every
    request and response type from src/api/tactet.schemas.ts. Do not write a fetch call
    for an endpoint that has a generated function, and do not declare a type that the
    generated files already have.
  - The one exception is a streamed execAgent call. Use getExecAgentUrl() for the path and
    ExecuteAgentModel for the body, and read the response line by line.
  - Do not edit the generated files. When the schema changes, run npx orval again.
```

Two lines of the existing block need a correction to match the server as it is now:

- "call /api/exec/search and run the first result": search returns up to three agents, best match first. Running the first is still a valid choice. A UI can instead show the list and let the user choose.
- "When resultCode is "ask", show a form built from askInput": `askInput` is a set of blocks, each with a message and a list of inputs, keyed by the branch that asked. The answers go back as the `inputs` of the next call, under the same keys, with one dictionary of input name to answer per block.

## 6. Additions to "Points to check in the generated code"

```html
<li>Request and response types are imported from the generated files. A type that the assistant declared itself for a request or a response is a copy that falls out of step with the server.</li>
<li>Every call checks <code>success</code> and shows <code>error.message</code> when it is false.</li>
<li>The fetcher sends the session cookie, with <code>credentials: "include"</code>. Without it, every call after sign-in returns status 401.</li>
<li>A search request has at least 8 characters. A shorter one is rejected with status 422.</li>
</ul>
```
