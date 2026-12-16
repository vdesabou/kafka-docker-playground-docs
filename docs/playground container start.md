# playground container start

▶️ Start a stopped container

Starts again a container stopped with `playground container stop` or  
`playground container kill`, keeping its definition and its data. For a  
Connect worker, waits until its REST API answers.

`--no-wait` returns as soon as the container is started: a worker that  
cannot finish its startup (the brokers are unreachable) answers 503  
starting on /health and nothing on /connectors, so waiting for the  
REST API would always fail. See `playground connector worker-health`.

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

#### `--no-wait`

🚀 Return as soon as the container is started, without waiting for the REST API of a Connect worker

## Examples

```bash
playground container start --container connect3
```

```bash
playground container start --container connect --no-wait
```


