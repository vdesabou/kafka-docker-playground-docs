# playground client-metrics describe

🔬 Describe client metrics subscriptions: metrics, interval and match

## Usage

```bash
playground client-metrics describe [OPTIONS]
```

## Options

#### `--name NAME`

📡 Subscription name

ℹ️ If not set, all subscriptions are described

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
playground client-metrics describe --name producers
```

```bash
playground client-metrics describe
```


