# playground cluster-link list

📋 List cluster links

Wraps kafka-cluster-links `--list`: name, link id, remote and local  
cluster ids and state of each link. `--wait-for-state` waits until the  
link (`--link` required) is in that state, e.g. ACTIVE.

## Usage

```bash
playground cluster-link list [OPTIONS]
```

## Options

#### `--link, -l LINK`

🔗 Only this cluster link

#### `--include-topics`

🗳 Also list the mirror topics of each link

#### `--wait-for-state STATE`

⏳ Wait until the link is in this state, e.g. ACTIVE (requires `--link`)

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
playground cluster-link list --cluster europe
```

```bash
playground cluster-link list --cluster europe --link demo-link --include-topics
```

```bash
playground cluster-link list --cluster europe --link demo-link --wait-for-state ACTIVE
```


