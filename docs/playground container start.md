# playground container start

▶️ Start a stopped container

Starts again a container stopped with `playground container stop` or  
`playground container kill`, keeping its definition and its data. For a  
Connect worker, waits until its REST API answers.

## Usage

```bash
playground container start [OPTIONS]
```

## Options

#### `--container, -c, --pod, -p CONTAINER`

🐳 container name (or pod name when cfk environment is used)

🎓 Tip: you can pass multiple containers by specifying `--container` multiple times

| Attributes      | &nbsp;
|-----------------|-------------
| Repeatable:     |  ✓ Yes
| Default Value:  | `connect`

## Examples

```bash
playground container start --container connect3
```


