# Groups, the development lead role and secrets in agents

Source material for the documentation site, written by the agent server session on 2026-12-10.
It describes behaviour as built in the cloud service release 52 and the agent server that follows
0.17.0. The UI is described in its own section, "In the UI", added by the UI session on 2026-12-10.
Notes for whoever turns this into pages are at the end.

## Summary

Three things are new:

- **Groups** decide which agents an end user can find and run.
- **Development lead** is a new role between developer and administrator. Changing
  configuration now needs it.
- **Secrets in agent code** are for development leads and above. A developer can no longer read a
  secret directly in an agent.

---

## Roles

Every user has one of five roles. They are listed in ascending order, and each role includes every
permission of the roles below it.

- **User**: runs searches and agents, and manages a personal profile.
- **Developer**: creates, validates and publishes agents, and changes an agent's title, tag, run
  limits and groups. Reads all configuration. Reads the Agent performance, Agent errors and LLM
  cost reports.
- **Development lead** (`devlead` in the API): everything a developer can do, plus changing
  configuration: the profiles (LLM, API, MCP and database), and the system settings other than
  sign-in. A development lead can also use a secret directly in an agent.
- **Administrator**: everything a development lead can do, plus users and their roles, groups,
  service accounts, the sign-in settings, license and encryption key rotation, freezing the
  account, and the User usage report.
- **Owner**: everything an administrator can do, plus the account's name, deleting the account,
  invoices and starting the paid service.

### What changed for developers

Before, a developer could save and delete profiles and change most system settings. Now a
developer can read all of them and change none. These need a development lead or above:

- saving or deleting a profile of any kind;
- changing agent servers, connection pools, encryption, secrets, compile settings, validation,
  the allowlist, system variables and hooks.

A developer who tries is refused with "Must be a devlead or admin to perform this action."

The sign-in settings still need an administrator.

### Permissions

| Capability | User | Developer | Development lead | Administrator | Owner |
|---|---|---|---|---|---|
| Run searches and agents | yes, within their groups | yes, all agents | yes, all agents | yes, all agents | yes, all agents |
| Create, validate, publish and describe agents | no | yes | yes | yes | yes |
| Change an agent's groups | no | yes | yes | yes | yes |
| Read profiles and system settings | no | yes | yes | yes | yes |
| Change profiles and system settings (other than sign-in) | no | no | yes | yes | yes |
| Use a secret directly in an agent | no | no | yes | yes | yes |
| See the account's list of groups | no | yes | yes | yes | yes |
| Create, rename and delete groups | no | no | no | yes | yes |
| Manage users, their roles and their groups | no | no | no | yes | yes |
| Change the sign-in settings | no | no | no | yes | yes |
| Grant the owner role, billing, delete the account | no | no | no | no | yes |

A service account can have any role except owner, including development lead.

---

## Groups

A group is a name, such as `hr` or `finance`. An account keeps a list of its groups. Groups answer
one question: **which agents can an end user find and run?**

- A user is in any number of groups, up to 200.
- An agent is in up to 10 groups, or is open to everyone.
- An end user can find and run an agent when the agent is open to everyone, or when the user and
  the agent share at least one group.

Groups limit **end users only**: people and service accounts with the user role, and their
integration tokens. Developers, development leads, administrators and owners are never limited
by groups. They see and run every agent. A company that needs to keep its developers apart
should use separate accounts, or separate agent servers that each hold one department's secrets.

An account that defines no groups works as before: every agent is open to everyone.

### The group list

- A group name is 1 to 256 characters. Any characters are allowed.
- `*` is reserved and cannot be created as a group. On an agent or a profile, `*` means open to
  everyone. On a user, `*` means every group.
- An administrator creates, renames and deletes groups. A developer can see the list.
- Renaming a group changes it everywhere at once: on every user, agent and profile that has it.
- A group cannot be deleted while a user, an agent or a profile still has it. Remove it from them
  first.
- A group must be on the list before it can be given to a user, an agent or a profile. Using an
  unknown name is refused with "Unknown group. An administrator must add it to the account's
  groups first."

### Giving groups to users

An administrator sets a user's groups. This replaces the user's whole list; an empty list leaves
the user with no groups, so the user can run only agents that are open to everyone. Groups can
also be given when a user or a service account is created.

A user with the user role and no groups is not locked out: they can still find and run every agent
that is open to everyone.

A user cannot see their own groups.

### Groups on an agent

An agent's groups are set on its draft and take effect when the draft is published.

- A developer can choose the groups on a draft.
- If the draft has no groups, validation fills them in: the groups that all the profiles the agent
  uses have in common. An agent that uses no profiles is open to everyone.
- A published agent's groups can be changed without publishing it again. The change is recorded
  in the audit log.

### Groups on a profile

A profile (LLM, API, MCP or database) is open to a set of groups, or to everyone. A development
lead sets this. A new profile is open to everyone.

A profile's groups do not limit who may write an agent that uses it. They limit **who the agent
can be offered to**:

- Every group an agent is in must be a group that every profile it uses is open to.
- So an agent that uses a profile open only to `finance` can be in `finance` and in no other
  group, and it cannot be opened to everyone.
- If the profiles an agent uses share no group at all, the draft fails validation.
- A group cannot be taken off a profile while an agent that is in that group uses the profile.

This is checked when a draft is validated, when it is published, and when a published agent's
groups are changed. The refusal reads "An agent's groups must be groups that every profile it uses
is open to."

### What an end user sees

- **Search** returns only agents the user may run. An agent outside the user's groups is never
  offered.
- **Running** an agent the user may not run is refused with "This agent does not exist or is not
  open to you." The message is the same whether the agent is missing or closed to the user, so it
  does not reveal that an agent exists.

The check is made by the cloud service on every run. An agent server cannot skip it, and a copy
of an agent held in an agent server's memory is not run for a user the cloud has refused.

---

## Secrets in agent code

An agent can read a secret in two ways:

1. **Through a profile.** The profile names the secret, for example an API key in a header. The
   agent server uses the value to make the call. The agent never receives it.
2. **Directly**, by writing `sys.secret['NAME']` in the agent. The value is then in the agent's
   hands, where it could be printed or sent somewhere.

A developer can use the first and not the second. Using a secret directly needs a development
lead or above. This goes by role alone; groups play no part.

For a developer:

- A draft that reads `sys.secret['NAME']` can be saved, but **validation fails**. The error names
  the expression and reads "only a devlead or admin can use a secret directly in an agent."
  A draft that fails validation is never handed to an agent server to run.
- **Publishing** such a draft is refused, which covers a person whose role was lowered after the
  draft was validated.
- **Making a draft from a published agent** whose own code reads a secret is refused with "Only a
  devlead or admin can create a draft of an agent that reads a secret directly."

A developer can still run an agent that reads a secret, and can write agents that use any
profile, including profiles that read secrets.

Secrets have no groups. Secret values never reach the cloud service: they stay where the agent
server runs.

---

## Groups and single sign-on

With OpenID Connect sign-in, a person's groups can come from the identity provider. Two settings
on the sign-in configuration control this:

- **Groups from the provider** (`groupsFromProvider`):
  - `off`: the provider's groups are ignored. Administrators set each person's groups in Tactet.
  - `matchingOnly` (the default): the person gets those of the provider's groups that are already
    on the account's list. The rest are ignored.
  - `autoCreate`: every group the provider sends is added to the account's list and given to the
    person.
- **Groups claim** (`groupsClaim`, default `groups`): which claim in the token holds the person's
  groups, as a list of names.

With `matchingOnly` and `autoCreate`, a person's groups are replaced at every sign-in whenever the
provider sends a list. Changes an administrator makes by hand are overwritten the next time that
person signs in.

---

## REST API

All calls are POST. The agent server passes them to the cloud service with the caller's token.

### New calls

| Call | Who | Body | Reply |
|---|---|---|---|
| `/api/admin/getGroups` | developer and above | none | `groups`: the account's list |
| `/api/admin/createGroups` | administrator, owner | `groups`: 1 to 100 names | `groups`: the whole list |
| `/api/admin/renameGroup` | administrator, owner | `name`, `newName` | `groups`: the whole list |
| `/api/admin/deleteGroup` | administrator, owner | `name` | `groups`: the whole list |
| `/api/admin/updateUserGroups` | administrator, owner | `emails`: 1 to 25, `groups` | `success` |
| `/api/dev/updateAgentGroups` | developer and above | `agentName`, `groups`: at least one | `success` |

`updateUserGroups` replaces the groups of every listed user. It takes service account addresses
such as `name@service` as well as email addresses.

`updateAgentGroups` with `["*"]` opens the agent to everyone.

### Changed calls

| Call | Change |
|---|---|
| `addUsers` | optional `groups` for the new users; `role` accepts `devlead` |
| `updateRole` | `role` accepts `devlead` |
| `getUsers`, `getUser` | each user has `groups`; `roleFacet` accepts `devlead`; `userCounts` has a `devlead` entry |
| `createServiceAccount` | optional `groups`; the reply has `groups`; `role` accepts `devlead` |
| `getServiceAccounts` | each service account has `groups` |
| `saveDraftNew`, `saveDraftAgent` | optional `groups`. Left out: unchanged. An empty list asks validation to fill it in |
| `getDraft` | has `groups` |
| `publishDraft` | `metaFieldsChanged` can contain `groups` |
| `getAgent`, `getAgentList` | each agent has `groups` |
| `upsertAgentConfigPart` | optional `groups`, beside `configValue`. Left out: unchanged |
| `getAgentConfigPart` | each part has `groups`, beside `configValue` |
| `getProfiles` | each profile has `groups` |
| `execAgent` | a run the caller may not make ends with `success: false`, `resultCode: "callFailed"` and the message "This agent does not exist or is not open to you." |

In every reply, `groups` is a list of names, and `["*"]` means everyone.

### Audit log

Changing a published agent's groups writes an entry of type `groupsUpdated`, with the agent's
name and its groups before and after.

---

## In the UI

Written by the UI session on 2026-12-10. It describes the UI as built against the agent server
that follows 0.17.0. Names in bold are the labels on screen.

### Roles

The UI calls the new role **Development Lead**. It appears wherever a role is shown or chosen: the
role filter and its counts on **Users**, the role lists on **Users** and **Service accounts**, and
under the person's name at the foot of the menu.

What each role finds in the menu:

| Menu section | User | Developer | Development Lead | Administrator | Owner |
|---|---|---|---|---|---|
| Search | yes | yes | yes | yes | yes |
| Agents: Drafts, Published | no | yes | yes | yes | yes |
| Profiles: LLM, API, Database, MCP | no | read only | yes | yes | yes |
| Guardrails: Compile rules, Allowlist, System variables, Runtime | no | read only | yes | yes | yes |
| Operations: Agent servers, Connection pools, Secrets & encryption, Hooks | no | read only | yes | yes | yes |
| Reports: Performance, Cost, Errors | no | yes | yes | yes | yes |
| Reports: Usage | no | no | no | yes | yes |
| Admin: Users, Groups, Authentication, Service accounts, License | no | no | no | yes | yes |
| Billing: Account, Invoices | no | no | no | no | yes |

A person with the user role has no platform menu at all, only search and their recent searches.

### Read-only pages for a developer

A developer can open every Profiles, Guardrails and Operations page and read it. On those pages:

- every field is disabled;
- there is no **Add**, **Update** or **Delete**;
- the bar at the foot of the page reads "Only a development lead or an administrator can change
  this." On **Secrets & encryption** the same sentence is under the page title.

A Development Lead sees the same pages with everything enabled.

### The Groups page

**Admin > Groups**, for administrators and the owner.

- **New groups** takes one name, or several separated by commas, and **Add** creates them.
- Each group in the list has **Rename** and **Delete**. Delete asks first.
- A delete the server refuses, because the group is still in use, leaves the group in the list and
  shows the server's message.
- From 8 groups the page has a filter box and a count. The list shows 25 groups at a time.

### Choosing groups

Groups are chosen the same way everywhere: a button that shows the current choice and opens a list
of checkboxes. Any number of groups can be ticked.

- The first entry in the list stands for `*`. It reads **Everyone** on agents, drafts and profiles,
  and **Every group** on users and service accounts. Ticking it clears the other ticks; ticking a
  group clears it.
- The button shows up to three names and then "+N more".
- The groups already chosen are listed first. From 8 groups there is a filter box. The list shows
  at most 100 groups at a time and says to type to narrow it.
- The foot of the list shows how many are chosen, with **Clear**, and the limit where there is one:
  10 on an agent or draft, 200 on a user or service account.

### Groups on users and service accounts

- **Users** has a **Groups** column. A long list is shortened to three names and "+N more".
- **Add Users** has an optional **Groups** field for the new users.
- Selecting one or more users shows **Set groups**. It replaces the groups of every selected user,
  and the dialog says so when more than one is selected.
- A user's own page has **Groups** below **Role**, with **Save groups**.
- **Service accounts** has a **Groups** column, an optional **Groups** field when creating one, and
  a **Groups** button on each row.

A person cannot see their own groups in the UI. Their profile page shows their role only.

### Groups on a profile

- Each of the four profile lists has an **Open to** column.
- **Open to** is the first field on a profile's page. A new profile starts as **Everyone**.
- A profile cannot be saved with nothing chosen. The page says "Choose at least one group, or
  Everyone."
- A save the server refuses, for example taking a group off a profile that an agent in that group
  uses, shows the server's message and keeps the change on screen.

### Groups on an agent

- **Published** has an **Open to** column, and the filter box matches group names.
- An agent's page shows "Open to ..." on the line under its name, next to the title, tag and run
  limits. The pencil beside it opens a dialog to change the groups without publishing again.
  **Save** is disabled while nothing is chosen.

### Groups on a draft

- The draft header has **Open to**. On a draft with no groups it reads **Set by validation**.
- After a validation run succeeds, the header shows the groups validation settled on.
- Choosing groups there and saving sends them with the draft. Changing them means the draft must be
  validated again, like any other change.
- When publishing finds that the published agent differs from the draft, **Groups** can be one of
  the differences it lists.

### Secrets in agent code

The UI adds nothing of its own here; it shows what the server says.

- A developer's draft that reads `sys.secret['NAME']` saves. A validation run lists the error
  under **Validation errors**, with the place in the definition, and **Publish** stays disabled.
- The refusals for publishing and for making a draft from an agent that reads a secret appear as
  the server's message.

### Running an agent that is not open to the person

Search does not offer it. A run that is refused shows the server's message, "This agent does not
exist or is not open to you."

### Single sign-on

On **Admin > Authentication**, under **More settings** in the single sign-on section:

- **Groups from the provider**, with three choices: "Ignore them" (`off`), "Use the ones this
  account has" (`matchingOnly`) and "Use all, adding new ones" (`autoCreate`). A new single sign-on
  setup starts on "Use the ones this account has".
- **Groups claim**, shown only when the groups are not ignored.

### Audit log

A change to a published agent's groups reads, for example, "“hr_helper” changed from open to
everyone to open to hr, finance".

### How this was checked

- All five roles were run through the UI against the dev cloud: the owner by signing in, the other
  four as service accounts with those roles.
- Seen working: the Groups page, groups on users, service accounts, profiles, agents and drafts,
  a validation run and a publish, the read-only pages, and the picker with 304 groups on the
  account.
- **Not seen in the UI**: the two single sign-on fields, because the test account's level does not
  offer single sign-on (they are covered by automated tests only); the audit log line (automated
  test only); the publish and make-a-draft refusals for secrets.
- No person with the user, developer, development lead or administrator role signed in with a
  password; those roles were service accounts.

---

## Notes for the website session

- **This conflicts with the current Users and roles page.** That page lists four roles and puts
  the Operations settings (agent servers, connection pools, secrets and encryption, hooks) under
  Administrator. In the API as built, a development lead can change every system setting except
  sign-in. The page's role list and permissions table need the fifth role either way.
- **Other pages this touches**: Users and roles, Service accounts, Single sign-on, Audit log, the
  profile pages, the secrets and secret vault pages, the search page, and the REST API reference.
- **Not verified by this session**: the two single sign-on settings were not run against a real
  identity provider, and the rule that an integration token is limited like the user who owns it
  is taken from the design and was not tested. Everything else here was exercised on the dev cloud
  through an agent server.
- **Not released yet.** The cloud service's production is on release 50, which has none of this.
  It arrives with the agent server release after 0.17.0 and cloud release 52.
- The display name "development lead" is this document's choice. The API value is `devlead`, and
  the cloud's messages say "devlead".
- The UI's label is "Development Lead". Its read-only notice says "a development lead or an
  administrator".
