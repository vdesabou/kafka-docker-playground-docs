# playground connector status

🧩 Show status of all connectors

The connector state, the state of each task, and for a failed task the  
full stack trace, which is the thing you actually need. Add `--verbose` to  
see the underlying REST call.

With CP 8.1+ (KIP-891), the plugin version the connector and its tasks  
run ('🔢 plugin version: 1.7.15', 'version' in `--json`), with a warning  
when they differ: a version change in progress (connector.plugin.version),  
or workers with different plugins installed.

With several workers (`--enable-multiple-connect-workers`), the worker of  
the connector and of each task, the leader (👑), and the tasks the  
status shows RUNNING but that do not run: on a worker that is down (💀,  
the status topic keeps the last state a crashed worker wrote), or on a  
worker that runs fewer tasks than the status says (the  
connector-running-task-count JMX metric of each worker;  
'running_tasks_per_worker' and 'worker_down' in `--json`).

☁️ Fully managed: supported (custom connectors too)

## Usage

```bash
playground connector status [OPTIONS]
```

## Options

#### `--verbose, -v`

🐞 Show command being ran.

#### `--connector, -c CONNECTOR`

🔗 Connector name

🎓 Tip: If not specified, the command will apply to all connectors

#### `--json`

🤖 Print the result as JSON on stdout, and nothing else (the log lines go to stderr)

#### `--fail-on-error`

❌ Exit 1 when a connector or one of its tasks is FAILED, or the connector is not found (by default the command exits 0, it only displays)

#### `--cluster CLUSTER`

🌍 Cluster to use in an mdc-\* environment (us or europe)

Default: the `PLAYGROUND_CLUSTER` environment variable, else the value set with `playground state set run.cluster <cluster>`. Ignored in the other environments.

| Attributes      | &nbsp;
|-----------------|-------------
| Allowed Values: | `us`, `europe`

## Examples

```bash
playground connector status
```

```bash
playground connector status --connector filestream-sink --json
```

```bash
playground connector status --fail-on-error
```

## Example output

```text
$ playground connector status
17:22:05 ℹ️ 🧩 Displaying status for 🌎onprem connector filestream-sink
Name                           Status       Tasks                                                        Stack Trace
-------------------------------------------------------------------------------------------------------------
filestream-sink                ✅ RUNNING  0:🟢 RUNNING                 -
-------------------------------------------------------------------------------------------------------------
```


