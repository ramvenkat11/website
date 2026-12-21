# Outdated information review: what still needs you

Updated 2026-12-21. Only the points that are still open. Answer by number.

1. **The "Secrets in agent code" page on the live site.** The page and its files are gone from the project. The copy on the live site stays until you say to delete it from the bucket at the next upload.

2. **The Focused agents vs skills page.** You wrote that you are thinking of removing it, because anything it says about harnesses will quickly be outdated. Nothing on it has changed since. Tell me when you decide: removing `html/harness.html` also means the menu entry, the links to it from the home page and Focused agents, and its md copy.

3. **"Configurable items" on the Account limits page.** I removed the "Agent run limits" section (the default time limit and LLM cost limit, which a developer changes for each agent). The default values, 60 seconds and $1.00, are now stated on the Time and cost limits page. If you meant other rows as well, name them.

4. **A name for the Search quality page.** Offered: "Search quality standards", "How we hold search to a high standard", "Search quality assurance", "Our standard for search". Also say whether the file name `search-quality.html` changes with it.

## For the s2oserver project

- The seeded instructions for Build with AI (`maintenance/data/prompts/draft_help.txt`) still teach `hasattr(conv, 'turns')`. You decided on `sys.exists`; the docs say `sys.exists` everywhere.
