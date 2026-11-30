# playground topic create

🆕 Create topic

Only needed when you want something other than the defaults, since  
`playground topic produce` creates the topic on the fly. Any extra  
argument is passed through to kafka-topics `--create`, so `--config` works  
as usual.

🍪 Deep dive: https://kafka-docker-playground.io/#/deep-dive-topic-administration  
🎬 Bite size session: https://kafka-docker-playground.io/#/sessions?id=%F0%9F%AA%9B-a-producer-gets-recordtoolargeexception

## Usage

```bash
playground topic create [OPTIONS] [--] [ARGUMENTS...]
```

## Options

#### `--verbose, -v`

🐞 Show command being ran.

#### `--topic, -t TOPIC`

🗳 Topic name

| Attributes      | &nbsp;
|-----------------|-------------
| Required:       | ✓ Yes

#### `--nb-partitions NB-PARTITIONS`

Number of partitions for the topic. (default is 1)

| Attributes      | &nbsp;
|-----------------|-------------
| Default Value:  | `1`

#### `--if-not-exists`

✅ Do nothing, and succeed, when the topic already exists (default: fail)

#### `--replica-placement FILE`

🌍 Replica placement JSON file (Multi-Region Clusters: replicas, observers, observerPromotionPolicy), set as topic config confluent.placement.constraints

Every broker needs a broker.rack. Comments are not allowed in the file.  
See https://docs.confluent.io/platform/current/multi-dc-deployments/multi-region.html#replica-placement

#### `--cluster CLUSTER`

🌍 Cluster to use in an mdc-\* environment (us or europe)

Default: the `PLAYGROUND_CLUSTER` environment variable, else the value set with `playground state set run.cluster <cluster>`. Ignored in the other environments.

| Attributes      | &nbsp;
|-----------------|-------------
| Allowed Values: | `us`, `europe`

## Examples

```bash
playground topic create --topic atopic
playground topic create --topic atopic --nb-partitions 8 --config retention.ms=30000 --config cleanup.policy=compact
playground topic create --topic atopic --if-not-exists
playground topic create --topic orders --replica-placement placement.json --config min.insync.replicas=2

```


