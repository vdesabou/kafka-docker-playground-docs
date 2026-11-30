# playground broker delegation-token expire

⌛ Expire a delegation token

With `--expiry-time-period` -1 (the default) the token is invalidated  
right away: a client logging in with it is refused. Only its owner  
and its renewers can expire it.

## Usage

```bash
playground broker delegation-token expire [OPTIONS]
```

## Options

#### `--hmac HMAC`

🔑 HMAC of the token

| Attributes      | &nbsp;
|-----------------|-------------
| Required:       | ✓ Yes

#### `--expiry-time-period MS`

⏳ Expiry time period in milliseconds (-1: invalidated right away)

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
playground broker delegation-token expire --hmac <hmac>
```

```bash
playground broker delegation-token expire --hmac <hmac> --expiry-time-period 60000
```


