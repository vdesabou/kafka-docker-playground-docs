# playground broker delegation-token create

🆕 Create a delegation token

Prints the token id, HMAC, owner, renewers, issue, expiry and max  
dates. `--json` prints {"token_id", "hmac", ...} only, for a script.

## Usage

```bash
playground broker delegation-token create [OPTIONS]
```

## Options

#### `--renewer-principal PRINCIPAL`

🧑 Renewer of the token, in principalType:name format (e.g. User:alice)

#### `--max-life-time-period MS`

⏳ Max life of the token in milliseconds (-1: delegation.token.max.lifetime.ms of the brokers, 7 days by default)

| Attributes      | &nbsp;
|-----------------|-------------
| Default Value:  | `-1`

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
playground broker delegation-token create
```

```bash
playground broker delegation-token create --renewer-principal User:alice --max-life-time-period 3600000
```

```bash
playground broker delegation-token create --json | jq -r .hmac
```


