# playground broker balancer status

⚖️ Status of the balancer

Wraps kafka-rebalance-cluster `--status` (Balancer status: ENABLED,  
DISABLED, STARTING, ERROR...) and `--describe` (the uneven load balance  
status: DISABLED with the trigger `EMPTY_BROKER`, STARTING, BALANCED,  
BALANCING). `--wait-for-status` waits until the balancer has that  
status: right after the start of the brokers it is STARTING.

## Usage

```bash
playground broker balancer status [OPTIONS]
```

## Options

#### `--wait-for-status STATUS`

⏳ Wait until the balancer status is this one (e.g. ENABLED)

#### `--max-wait SECONDS`

⏱️ Max time in seconds to wait with `--wait-for-status` (default is 600)

| Attributes      | &nbsp;
|-----------------|-------------
| Default Value:  | `600`

#### `--verbose, -v`

🐞 Show command being ran.

#### `--cluster CLUSTER`

🌍 Cluster to use in an mdc-\* environment (us or europe)

Default: the `PLAYGROUND_CLUSTER` environment variable, else the value set with `playground state set run.cluster <cluster>`. Ignored in the other environments.

| Attributes      | &nbsp;
|-----------------|-------------
| Allowed Values: | `us`, `europe`

## Examples

```bash
playground broker balancer status
```

```bash
playground broker balancer status --wait-for-status ENABLED --max-wait 900
```


