# playground cluster-link mirror describe

🔬 Describe mirror topics: state and lag of each partition

`--wait-for-state` waits until every partition of the mirror topic  
(`--topic` required) is in that state, e.g. ACTIVE.

## Usage

```bash
playground cluster-link mirror describe [OPTIONS]
```

## Options

#### `--topic, -t TOPIC`

🪞 Mirror topic(s), comma separated (default: all)

#### `--link, -l LINK`

🔗 Only the mirror topics of this cluster link

#### `--wait-for-state STATE`

⏳ Wait until the mirror topic is in this state, e.g. ACTIVE (requires `--topic`)

#### `--max-wait SECONDS`

⏱️ Max time in seconds to wait (default is 120)

| Attributes      | &nbsp;
|-----------------|-------------
| Default Value:  | `120`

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
playground cluster-link mirror describe --cluster europe --topic demo
```

```bash
playground cluster-link mirror describe --cluster europe --topic demo --wait-for-state ACTIVE
```


