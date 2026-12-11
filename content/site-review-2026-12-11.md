# Site review, 2026-12-11

A full pass over the 16 web pages (`html/*.html`) and the 154 docs pages (`docsrc/**`). Every page was read completely. Facts in doubt were checked by reading the code of the agent server, the cloud service and the skill (reading only).

This file lists what needs your input: each item has a number, the place, the problem and a proposed fix. The last section lists what belongs to other projects.

Nothing is deployed.

## What was checked and is clean

- 175 pages: no broken links or anchors, no comments, sitemap complete, API address correct.
- No "Search2o" in visible text. Jev and TypeSafe are named only on Data privacy. No agent server version is named. No all-caps headings.
- No misspelt or doubled words (dictionary check over every page).
- Every page's title, meta description and og:description agree with each other and with the page. Every figure's aria-label agrees with its figure.
- The md copies in `content/pages` match their web pages.
- Five roles on every page; groups described as available on every page; the Access control pages are linked from their new place everywhere.
- Every search figure agrees with the Search quality tables.
- Every "The API" table agrees with the role checks in the cloud service.
- The legal pages were checked only for names, dates and addresses. Their text was not reviewed.

## Still open

| # | Where | What | State |
|---|---|---|---|
| 2 | `docsrc/support-licensing/account-limits.html:76` | "A search request can be up to 1,000 characters, and all of it is kept." The cloud service allows 1,000; the agent server accepts up to 10,000 and passes on the first 500. | Kept as an open issue |
| 3 | Page source of every page | The old short name in names a visitor does not see: `s2o-theme`, `data-s2o-demo`, the `s2o-` style classes, `window.SEARCH2O_CONFIG` | To rename, low priority. The demo script and demo styles are built by the UI project, so the rename has to happen there too |
| 4 | `docsrc/gui/*` (the UI section) | The License page and the account name; two pages titled "Build with AI" | Left for your separate task on the UI section |
| 5 | The bucket | The old addresses under `docs/system-management/` (users-and-roles, groups, service-accounts, authentication, single-sign-on). The local copies are already gone. | To remove from the bucket at the next deploy. The live site still links to them until then |
| 6 | `content/pages/*.txt` (4 files), `html/images/og13.png`, `og14.png`, `og15.png` | You said to remove them; the delete command is blocked in this session | Run the command given in the chat |

## Other projects (nothing was changed there)

- **Agent server:** the description of the `deleteGroup` route says the group "is removed from every user, agent and profile". The cloud service refuses the delete while the group is in use, which is what the docs say.
- **Agent server:** the description of the `freeze` route says developers can still create drafts. The cloud service blocks drafts too, which is what the docs say.
- **Agent server:** it accepts a search request of up to 10,000 characters and passes on the first 500; the cloud service allows 1,000 (see item 7).
- **Cloud service:** the docs summaries used by "ask the docs" are keyed by the old page addresses under `system-management/`.
