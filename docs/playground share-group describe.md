# playground share-group describe

🔬 Describe share group

By default, shows the start offset and lag of every partition read by  
the group, followed by the total lag. The start offset is the  
earliest offset of the records still in flight: records after it may  
already be acknowledged. Use `--members` for the members and their  
assigned partitions, `--state` for the coordinator and the state.

`--wait-for-members` waits until the group has at least that many  
members, then shows them: start the consumers in the background,  
wait for them, then produce.

⚠️ The assignor of a share group can leave a member without any  
partition (#PARTITIONS 0), even when the topic has only one.

## Usage

```bash
playground share-group describe [OPTIONS]
```

## Options

#### `--group, -g GROUP`

📬 Share group name

ℹ️ If not set, all share groups are described

#### `--members`

🧑‍🤝‍🧑 Display members of the group and their assigned partitions

#### `--state`

🚦 Display state of the group (coordinator, state, number of members)

#### `--wait-for-members NB`

⏳ Wait until the group has at least this number of members (requires `--group`)

#### `--max-wait SECONDS`

⏱️ Max time in seconds to wait with `--wait-for-members` (default is 60)

| Attributes      | &nbsp;
|-----------------|-------------
| Default Value:  | `60`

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
playground share-group describe --group orders-workers
```

```bash
playground share-group describe --group orders-workers --members
```

```bash
playground share-group describe --group orders-workers --wait-for-members 3
```

## Example output

```text
$ playground share-group describe --group payments-workers
12:30:24 ℹ️ 🔬 Describing share group payments-workers
GROUP            TOPIC           PARTITION  START-OFFSET  LAG
payments-workers payments        0          4             0
12:30:25 ℹ️ 🏁 Total lag for share group payments-workers: 0
```


