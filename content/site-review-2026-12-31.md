# Site and docs review, 2026-12-31: what is still open

Everything that was fixed, and everything you answered "keep it as is", has been removed from
this file. Nothing is deployed.

## 1. Still open

**Other languages and Speed tables on the Search tests page.** Both were measured before the
four catalogs were rewritten. The Other languages test uses the Large corporation catalog (its
English row says 93.5%), and the Speed table includes all four. Neither is in the new test
files, so I left both as they were. Rerun them, or leave them?

## 3. Choices I made while applying your answers (say if any is wrong)

- **D1.** The tickets example on the Agent development page read the user's email to list "my"
  tickets. With `sys.request` only, it now searches the open tickets for the request
  (`"search": "{ sys.request }"`), the file is `open_tickets.jsonc`, and the sentence above it
  reads "This agent finds the open IT tickets that match a request…".
- **D5.** The Terms of Service and the license are two documents; the terms say the agent
  server "may be distributed under a separate software license". The checkbox now reads "I
  accept the Terms of Service, the Software License and the Privacy Policy", with a link to the
  license, and the two messages in the sign-up script match.
- **D7.** Windows PowerShell commands added to Running the server, License key and LLM vendors.
  The `curl` examples on the REST pages are unchanged.
- **E1, E2.** Removed "checked on October 3, 2026", "as of October 2026" and "Pages opened on
  October 3 and 4, 2026". The publication dates in the lists of sources stay, because they
  identify the articles.
- **E3.** Single sign-on page, Entra note: Entra does not send `email_verified`, so the note
  now says to set `requireVerifiedEmail` to false. Not tested against Entra.
- **F7.** `sys.secret.NAME` everywhere, except the sentence that documents both forms (it quotes
  the validation message) and `sys.secret['my-api.key']`, a name that dot notation cannot write.
- **A2.** "Credentials are never sent to the cloud service." I did not write "encrypted" for
  cloud-based secrets, because I could not tell which feature you meant; the docs list three
  sources (environment variables, files, your vault hook).
