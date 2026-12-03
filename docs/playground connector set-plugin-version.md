# playground connector set-plugin-version

🔢 Run a connector on another version of its plugin installed on the worker (connector.plugin.version, KIP-891, CP 8.1+)

Sets "connector.plugin.version" in the config of the connector (or removes  
it with `--version` latest: the connector then runs the latest version  
installed), then waits for the connector and its tasks to be RUNNING and  
shows the version they run. Only that connector changes: the others, and  
the worker, are not restarted. Sink offsets and source offsets are kept.  
Without `--connector`: every connector, one after the other.

A version that is not installed on the worker ('playground connector  
plugins' lists them) is installed from Confluent Hub next to the one of  
the example, then the connect worker(s) restart, since a worker scans its  
plugin path only at startup: every connector restarts once (`--no-install`  
to refuse instead; cfk and ansible: refused). `playground update-version`  
installs it again. To have it from the start: 'playground run  
`--connector-extra-version` `<version>`'. A Maven range ([1.7.0,1.7.13), the  
highest version installed in it) is checked by the worker.

☁️ Fully managed: not supported (Confluent Cloud picks the version)

## Usage

```bash
playground connector set-plugin-version [OPTIONS]
```

## Options

#### `--verbose, -v`

🐞 Show command being ran.

#### `--connector, -c CONNECTOR`

🔗 Connector name

🎓 Tip: If not specified, the command will apply to all connectors

#### `--version VERSION`

🔢 Plugin version (for example 1.7.12), a Maven range, or latest to remove connector.plugin.version

| Attributes      | &nbsp;
|-----------------|-------------
| Required:       | ✓ Yes

#### `--no-install`

🚫 Refuse a version that is not installed on the worker, instead of installing it (and restarting connect)

## Examples

```bash
playground connector set-plugin-version --connector http-sink --version 1.7.12
```

```bash
playground connector set-plugin-version --connector http-sink --version latest
```

```bash
playground connector set-plugin-version --version 1.7.12
```


