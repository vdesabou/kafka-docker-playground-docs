# playground container stop

🛑 Stop a container cleanly

Sends SIGTERM and lets the process shut down (a Connect worker stops  
its tasks and leaves its group), then SIGKILL after `--timeout` seconds.  
`playground container kill` simulates a crash instead.  
Bring it back with `playground container start`.

## Usage

```bash
playground container stop [OPTIONS]
```

## Options

#### `--container, -c, --pod, -p CONTAINER`

🐳 container name (or pod name when cfk environment is used)

🎓 Tip: you can pass multiple containers by specifying `--container` multiple times

| Attributes      | &nbsp;
|-----------------|-------------
| Repeatable:     |  ✓ Yes
| Default Value:  | `connect`

#### `--timeout SECONDS`

⏳ seconds to wait for a clean shutdown before SIGKILL

| Attributes      | &nbsp;
|-----------------|-------------
| Default Value:  | `30`

## Examples

```bash
playground container stop --container connect3
```

```bash
playground container stop -c broker2 --timeout 60
```


