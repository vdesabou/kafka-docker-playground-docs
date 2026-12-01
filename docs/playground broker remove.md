# playground broker remove

🧹 Remove a broker with Self-Balancing

Wraps kafka-remove-brokers `--delete`: Self-Balancing moves the replicas of  
the broker to the other brokers, then shuts it down (and unregisters it,  
with KRaft). Then waits for the removal to end (kafka-remove-brokers  
`--describe`: Partition Reassignment and Broker Shutdown COMPLETED, status  
SUCCESS), up to `--max-wait` seconds.

Right after the start of the cluster, Self-Balancing has not collected  
enough metrics yet and refuses the removal (insufficient metrics: up to  
30 minutes according to the docs): the request is retried until `--max-wait`.  
The removal is refused when the broker has the only replica of a partition.

With `--status`, only displays the status of a removal.

🎓 Tip: the container of a removed broker restarts on its own (restart:  
always): it comes back empty, and Self-Balancing fills it (trigger  
`EMPTY_BROKER`), like a broker added to the cluster.

## Usage

```bash
playground broker remove [OPTIONS]
```

## Options

#### `--broker, -b BROKER`

🖥️ Broker id

| Attributes      | &nbsp;
|-----------------|-------------
| Required:       | ✓ Yes

#### `--status`

🔎 Only display the status of the removal of the broker

#### `--no-wait`

⏩ Do not wait for the removal to end

#### `--max-wait SECONDS`

⏱️ Max time in seconds for the request to be accepted, then for the removal to end (default is 1800)

| Attributes      | &nbsp;
|-----------------|-------------
| Default Value:  | `1800`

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
playground broker remove --broker 3
```

```bash
playground broker remove --broker 3 --status
```


