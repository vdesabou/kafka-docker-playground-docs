# playground broker delegation-token describe

🔎 Describe the delegation tokens

All the tokens the principal of the CLI owns or can describe, or the  
ones of `--owner-principal`.

## Usage

```bash
playground broker delegation-token describe [OPTIONS]
```

## Options

#### `--owner-principal PRINCIPAL`

🧑 Owner (or renewer) of the tokens, in principalType:name format

#### `--json`

📄 Print the tokens as JSON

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
playground broker delegation-token describe
```

```bash
playground broker delegation-token describe --owner-principal User:client --json
```


