# playground broker scram list

📋 List the users and their SCRAM mechanisms

## Usage

```bash
playground broker scram list [OPTIONS]
```

## Options

#### `--user, -u USER`

🧑 User name (without User:)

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
playground broker scram list
```

```bash
playground broker scram list --user orders-app
```


