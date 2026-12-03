# playground control-center alerts

🔔 Active alerts of the Alertmanager of Control Center

Reads /api/v2/alerts?active=true of the alertmanager-c3-v2 container  
(from the netshoot image in its network namespace, nothing is  
installed in it): the alert name, its state, when it started and its  
summary. Prometheus (prometheus-c3-v2) evaluates the alerting rules  
(the triggers of the Control Center UI, any other rule) and sends the  
alerts to it.

`--wait-for` active waits until an alert named `--name` is active,  
`--wait-for` resolved until it is not active anymore, up to `--max-wait`  
seconds (exit 1 on timeout).

The environments set `CONFIG_PATH`=/mnt/config on prometheus-c3-v2 and  
alertmanager-c3-v2, with a prometheus-generated.yml that sends the  
alerts to alertmanager-c3-v2:9093 (environment/plaintext/  
control-center-v2-config): the triggers created in the Control Center  
UI fire. An example can add Prometheus alerting rules as  
/mnt/config/playground-`<name>`-rules.yml (other/control-center-alerts).

## Usage

```bash
playground control-center alerts [OPTIONS]
```

## Options

#### `--name, -n NAME`

🏷️ Only the alerts with this name (label alertname)

#### `--wait-for STATE`

⏳ Wait until the alert of `--name` is active, or resolved (not active anymore)

| Attributes      | &nbsp;
|-----------------|-------------
| Allowed Values: | `active`, `resolved`

#### `--max-wait SECONDS`

⏱️ Max time in seconds to wait with `--wait-for` (default is 300)

| Attributes      | &nbsp;
|-----------------|-------------
| Default Value:  | `300`

#### `--json`

🤖 Print the alerts as JSON (name, state, starts_at, summary, labels)

#### `--verbose, -v`

🐞 Show command being ran.

## Examples

```bash
playground control-center alerts
```

```bash
playground control-center alerts --name PlaygroundUnderReplicatedPartitions --wait-for active --max-wait 300
```

```bash
playground control-center alerts --name PlaygroundUnderReplicatedPartitions --wait-for resolved
```

## Example output

```text
$ playground control-center alerts --name PlaygroundUnderReplicatedPartitions --wait-for active
14:06:45 ℹ️ ⏳ Waiting up to 300 seconds for alert PlaygroundUnderReplicatedPartitions to be active in Alertmanager
14:07:01 ℹ️ ✅ alert PlaygroundUnderReplicatedPartitions is active
NAME                                 STATE   STARTS AT                 SUMMARY
PlaygroundUnderReplicatedPartitions  active  2026-12-01T13:06:58.123Z  under replicated partitions in cluster MkU3OEVBNTcwNTJENDM2Qk: 165
```


