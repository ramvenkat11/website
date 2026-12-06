# One agent server, 80 agents at once

We ran a single Tactet agent server on a 2 vCPU machine and kept raising the number of agents
running on it at the same time. At 80 agents at once it completed about 24 agent runs per second,
with no failed runs, and each run took less than 0.15 seconds longer than when one agent ran
alone.

## What we ran

Real, published agents, run by 30 users of one account against the Tactet cloud service.

| | |
|---|---|
| Agent server | One Tactet agent server process |
| Machine | Google Cloud n2-standard-2: 2 vCPUs, 8 GB memory, Ubuntu 24.04, Python 3.12 |
| Agents | 10 agents: 6 that make one language model call, 2 that run two functions in parallel, each with its own language model call, and 2 that store and recall memory before their language model call |
| Users | 30 users, each running a few agents at a time |
| Conversations | Every user held three-turn conversations: a new conversation, then two follow-ups in it |
| Load | Each user started the next run as soon as the previous one answered |

The agent server is a single asynchronous process, so it uses one core. The second vCPU is left to
the operating system.

## Results

The time shown is what Tactet added to each run: everything except the language model's own time
to answer. It includes the agent server's work and its calls to the Tactet cloud service.

| Agents at once | Runs per second | Median time added | 95th percentile | Server CPU | Failed runs |
|---|---|---|---|---|---|
| 1 | 0.3 | 0.29s | 0.31s | 1% | 0 |
| 10 | 3.0 | 0.28s | 0.33s | 5% | 0 |
| 25 | 7.5 | 0.28s | 0.37s | 12% | 0 |
| 50 | 14.7 | 0.31s | 0.38s | 24% | 0 |
| 60 | 17.8 | 0.31s | 0.41s | 28% | 0 |
| 70 | 20.9 | 0.30s | 0.40s | 33% | 0 |
| **80** | **23.8** | **0.32s** | **0.44s** | **37%** | **0** |
| 90 | 26.1 | 0.35s | 0.87s | 41% | 0 |
| 100 | 26.2 | 0.60s | 1.57s | 44% | 0 |

These times are for agents without memory. Agents that use memory make two more calls to the
cloud service per run, which adds about a quarter of a second.

- **From 1 to 80 agents at once, the time added barely moves:** 0.03 seconds at the median and
  0.13 seconds at the 95th percentile.
- **Throughput levels off at about 26 runs per second** from 90 agents at once. Beyond that, more
  agents only make each run wait longer.
- **The server process used 138 to 143 MB of memory** at every level.
- **The server stayed responsive throughout.** A request it answers by itself took 3 to 4
  milliseconds at every level.

## What this means for sizing

Plan for about 24 agent runs per second on each agent server. How many agents that is at the same
time depends on how long each run takes, because the server spends most of a run waiting for the
language model:

    agents at the same time  =  runs per second  x  seconds per run

| Typical run, including the language model | Agents at once at 24 runs per second |
|---|---|
| 1.5s | 36 |
| 3.3s | 80 |
| 6s | 144 |
| 10s | 240 |

The agent server keeps no state of its own, so more servers behind a load balancer carry more
load.

## How we measured

- Each level ran for 75 seconds. The first 15 seconds were not counted, and runs that started in
  the next 60 seconds were.
- The whole test was repeated three times, and every figure above is the median of the three.
  Runs per second differed by less than one run per second between repeats at any level.
- Before the measured rounds, the system ran under similar load for over an hour so that the cloud
  service's database had settled.
- At 50 agents at once, the first half of each measurement was slower while the system adjusted to
  the jump from 25. Only the second half of that level is counted.
- Every run was recorded individually: when it was sent, when it answered, which agent, whether it
  was a new conversation or a follow-up, and its result. The server's CPU and memory were sampled
  every second.

## Settings used

By default an agent server opens at most 20 connections in each connection pool. The test raised
the API connection pool, used for language model calls, above the number of runs at once. With 20
connections, an agent server can hold only about 20 language model calls in flight at the same
time.
