# playground connector worker-health

🩺 Health of the Connect workers (GET /health, KIP-1017)

Says whether each worker is able to work, which "curl /connectors" does  
not: the health endpoint is served by the herder tick thread, the same  
thread that reads the config topic, runs the rebalances and answers the  
connector endpoints.

- ✅ 200 healthy: startup is done and the worker answers
- ⏳ 503 starting: startup is not finished (reading the internal

topics, joining the group). Every other endpoint fails meanwhile,  
usually with "Cannot complete request momentarily due to no known  
leader URL"

- ❌ 500 unhealthy: startup is done, but the thread did not answer

within the 10 seconds the endpoint waits: it is blocked, and the  
/connectors endpoints hang or time out too

- 💀 no answer at all: the REST API does not listen (the container is

starting or gone)

Checks connect, connect2 and connect3 when they run (`--worker` for one of  
them), the port-forwarded service on cfk. Exits 1 when a worker is not  
healthy, so it can gate a script, with `--wait-healthy` to wait for the  
workers to be up.

The endpoint needs Apache Kafka 3.9 / CP 7.9 or later (🤷 404 before  
that).

☁️ Fully managed: not supported

🍪 Deep dive: https://kafka-docker-playground.io/#/deep-dive-connector-troubleshooting

## Usage

```bash
playground connector worker-health [OPTIONS]
```

## Options

#### `--cluster CLUSTER`

🌍 Cluster to use in an mdc-\* environment (us or europe)

Default: the `PLAYGROUND_CLUSTER` environment variable, else the value set with `playground state set run.cluster <cluster>`. Ignored in the other environments.

| Attributes      | &nbsp;
|-----------------|-------------
| Allowed Values: | `us`, `europe`

#### `--worker WORKER`

🔍 Only this worker (connect, connect2, connect3), instead of every running one

#### `--wait-healthy`

⏳ Wait until every worker is healthy (up to `--max-wait` seconds)

#### `--max-wait MAX-WAIT`

⏳ Maximum time to wait with `--wait-healthy`, in seconds (default 120)

| Attributes      | &nbsp;
|-----------------|-------------
| Default Value:  | `120`

#### `--json`

📜 Output as json, one entry per worker (http_code, status, message, healthy)

## Examples

```bash
playground connector worker-health
```

```bash
playground connector worker-health --worker connect2
```

```bash
playground connector worker-health --wait-healthy --max-wait 180
```

```bash
playground connector worker-health --json
```


