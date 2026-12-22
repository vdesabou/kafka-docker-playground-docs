# playground connect describe

🏗️ Describe the worker group of the Connect cluster

`playground connector status` shows where each task runs, not the  
group. This reads the latest 'Joined group at generation' line of  
each worker log (its GET /health, the generation, the protocol: eager, compatible or  
sessioned, the leader, what the worker got and what it had to give  
back, the scheduled rebalance delay left), counts the rebalances since  
the worker started, describes the three internal topics and reads the  
session key from the config topic. Then one ✅ / ⚠️ / ❌ line per  
problem, with what to do:

- **health**: a worker blocked (GET /health 500: its herder thread does not answer), starting, or gone
- **cluster**: workers with another group.id or other storage topics (two clusters sharing a topic)
- **worker configs**: converters, connect.protocol or scheduled.rebalance.max.delay.ms that differ
- **group**: a worker that never joined, a rebalance in progress or stuck, different generations or leaders, an assignment error
- **scheduled rebalance**: lost assignments held for a departed worker, and the time left
- **coordinator**: the group coordinator lost and the assignment revoked
- **assignment**: connectors and tasks of the REST API that no worker got
- **internal topics**: not compacted, a config topic with more than one partition, a replication factor below 3
- **session key**: older than inter.worker.key.ttl.ms (not rotated by the leader)

Exits with 1 when there is a problem (❌).

🧪 Docker only: not cfk, not ccloud.

## Usage

```bash
playground connect describe [OPTIONS]
```

## Dependencies

#### *python3*

visit https://www.python.org/downloads/ to install

## Options

#### `--verbose, -v`

🐞 Show command being ran.

#### `--worker, -w WORKER`

🐳 Worker container (default: every running connect, connect2, connect3 container)

| Attributes      | &nbsp;
|-----------------|-------------
| Repeatable:     |  ✓ Yes

#### `--json`

🤖 Print the result as JSON on stdout, and nothing else (the log lines go to stderr)

## Examples

```bash
playground connect describe
```

```bash
playground connect describe --worker connect --worker connect2
```

```bash
playground connect describe --json | jq '.workers[] | {name, generation: .last_join.generation}'
```


