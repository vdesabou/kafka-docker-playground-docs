# playground broker scram set

🔑 Add or replace the SCRAM credential of a user for a mechanism

## Usage

```bash
playground broker scram set [OPTIONS]
```

## Options

#### `--user, -u USER`

🧑 User name (without User:)

| Attributes      | &nbsp;
|-----------------|-------------
| Required:       | ✓ Yes

#### `--mechanism, -m MECHANISM`

🧂 SCRAM mechanism

| Attributes      | &nbsp;
|-----------------|-------------
| Default Value:  | `SCRAM-SHA-256`
| Allowed Values: | `SCRAM-SHA-256`, `SCRAM-SHA-512`

#### `--password PASSWORD`

🔒 Password

| Attributes      | &nbsp;
|-----------------|-------------
| Required:       | ✓ Yes

#### `--iterations ITERATIONS`

🔁 Iterations (4096 at least)

| Attributes      | &nbsp;
|-----------------|-------------
| Default Value:  | `8192`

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
playground broker scram set --user orders-app --mechanism SCRAM-SHA-256 --password orders-app-secret
```


