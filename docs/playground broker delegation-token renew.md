# playground broker delegation-token renew

🔁 Renew a delegation token

Pushes the expiry date of the token (never beyond its max date). Only  
its owner and its renewers can renew it.

## Usage

```bash
playground broker delegation-token renew [OPTIONS]
```

## Options

#### `--hmac HMAC`

🔑 HMAC of the token

| Attributes      | &nbsp;
|-----------------|-------------
| Required:       | ✓ Yes

#### `--renew-time-period MS`

⏳ Renew time period in milliseconds (-1: delegation.token.expiry.time.ms of the brokers, 24 hours by default)

| Attributes      | &nbsp;
|-----------------|-------------
| Default Value:  | `-1`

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
playground broker delegation-token renew --hmac <hmac>
```

```bash
playground broker delegation-token renew --hmac <hmac> --renew-time-period 3600000
```


