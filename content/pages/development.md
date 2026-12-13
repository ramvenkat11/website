# Agent development

A focused agent is a simple JSON structure with Python expressions. The 20 built‑in commands encapsulate everything an agent needs. Build with AI writes the agent. Developers refine it in the schema‑aware agent editor, then validate and publish it from the same place. Every command and setting is defined by a schema. Build with AI, the agent editor and validation all work from that schema, in the development environment that is part of the UI.



## Build, edit, validate, publish, describe

The UI includes a complete development environment for agents. An agent goes through five steps before users can run it.


## Build with AI

Build with AI writes or modifies an agent from a description of what the agent should do. It works from the same schema that the editor and validation use. It receives your request, the draft with its prompts, the documentation of each profile that the draft uses (not the profile itself), and the account's allowlist, compile rules and system variables. It never sees the organization’s APIs and databases, so it leaves paths, queries and parameters empty, with a comment that says what belongs there.

Try the Build with AI demo with a description of an agent or one of the examples.


## Edit

A draft is private to the developer who created it. The schema‑aware agent editor is built on Monaco, the editor inside Visual Studio Code. It suggests the commands and fields allowed at the cursor, and it points out mistakes as the developer types.


## Validate

Validation checks the agent code against the schema and the security rules. It also confirms that everything the agent names exists in the account. The agent server then runs the draft against a sample request, the validation request, and shows the trace: every command that ran, the values it received, and what it returned. A draft cannot be published until it validates.

The Trace an agent run demo shows a trace of a running agent.


## Publish

Publishing gives the agent a version and makes it ready to run. When several developers edit the same agent, each works on a separate draft and merges the others’ changes before publishing.


## Describe

A published agent cannot be matched by search until it is described in plain language. Search indexes that description and makes the agent available to users. When search returns more than one agent, a user or an agent harness chooses among them by title.




## An agent is a JSON structure with Python expressions

Below is a complete agent, written in JSONC (JSON with comments). It searches a knowledge base for the user’s request and has an LLM write the answer from the best passages.

[figure: A complete agent with five notes]

Every value keeps its JSON meaning, with one extension: a string enclosed in braces is a Python expression, evaluated when the agent runs. Any other string is plain text. Most strings are allowed to be a Python expression. The exceptions are names that validation checks, such as function, prompt, profile, variable and MCP tool names, and a few fixed texts such as an ask input’s label and options. An expression can read variables, the result of the last command, and what the runtime provides, such as the user’s request. Each expression is compiled and validated. It can use only the objects and functions on an allowlist that development leads maintain, and it cannot use unsafe Python. It runs in a controlled runtime.


## Every agent has the same structure

An agent is a set of functions. Each function contains an ordered list of named commands. The commands run in the order in which they are declared.

[figure: The structure of an agent and the 20 commands]

A command is a key, and its value contains the command’s fields: an object for most commands, and a single value for simple ones such as progress and trace. To use a command a second time in the same function, add a suffix after a dot: api, then api.2. The syntax and structure pages explain all the rules.

Many commands are platform features: ask saves the agent’s state and resumes after the user answers, memory indexes long‑term memories in a vector database and searches them, and llm encapsulates the interaction with LLM vendors.

Every run starts in main. Another function runs when a function calls it with func or parallel, or when an LLM calls it as a tool.


## A function can be a tool for the LLM

This agent answers questions about orders. Its function getOrder looks up one order through an API, and the LLM decides when to call it.

[figure: An agent with a tool, with six notes]


## An agent takes its values from the request

An agent receives its request as one plain-language string. The `ask` command takes the values that the agent needs from the request, and asks the user only for what the request did not say.

[figure: A complete agent with four notes]

For the request “Book me business class from Oslo to Paris, window seat please”, the agent does not pause: the city, the cabin and the note are all in the request. For “I want to fly to Paris”, the agent keeps the city, pauses, and asks for the cabin and the note. When the user answers, the agent resumes at the same command. The `ask` command page explains what is read and when the agent pauses.


## Systems and prompts are defined outside the agent code

An agent names the systems it calls and the prompts it sends. The connection details are in platform-wide profiles, and the text of each prompt is kept with the agent, outside its code. In Tactet, a prompt also keeps the message history of its exchange with the LLM. This agent lists a user’s open IT tickets and has an LLM say where each one stands.

[figure: A complete agent beside the three things it names]

A profile is shared by every agent that names it. A secret is read from the vault by name, so its value appears in neither the profile nor the agent. Developers reach secrets through profiles; reading a secret directly in an agent needs a development lead. A prompt’s system and user text are written like any other string: plain text, or a Python expression that reads the agent’s variables.

The agent runtime handles everything the agent does not specify: credentials, connections to enterprise systems, streaming, conversation state, pauses for a user’s answer, and the time and cost limits for every run.

## Where to read more

The agent definition section explains the structure of an agent, its variables, and its Python expressions in detail. The command reference describes every command. The getting started guide explains how to write and run a first agent.
