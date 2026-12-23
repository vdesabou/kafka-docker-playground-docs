# playground config ccloud-api-key-expiration-days

⏳ lifetime in days of the Confluent Cloud API keys that the playground stores and reuses: `CLUSTER_CREDS` and `SCHEMA_REGISTRY_CREDS` (playground.ini, the cluster configs cache, playground account ccloud setup), the Flink API key of playground flink sql, and `CONFLUENT_CLOUD_API_KEY` / `AUDIT_LOG_CLUSTER_API_KEY` when they are in the secrets store (replaced when they expire, checked once a day by the ccloud runs and by playground account ccloud setup; new ones get this lifetime)

Default is 60. 0: no expiration (unless the organization sets a maximum API key expiration). Otherwise at least 38.

A stored key that expires within 31 days is replaced by the next run, before Confluent Cloud starts emailing its owner about keys that expire within 30 days (same resource and owner, written where the old one is kept: playground.ini, or the secrets store with playground secrets set, which also updates the GitHub Actions secret when secrets.github-repo is set); the old key is not deleted, it expires by itself. A key exported in your shell only gets a warning, and so does CI, which cannot update its own secrets: a local run within the 31 days replaces and pushes them. Requires Confluent CLI 4.85.0 or later (confluent api-key create `--expires-at`), checked before any key is created.

Keys that a run deletes itself (ccloud/tableflow, ccloud/rtce…) always expire the next day.

## Usage

```bash
playground config ccloud-api-key-expiration-days DAYS
```

## Arguments

#### `DAYS`

days

| Attributes      | &nbsp;
|-----------------|-------------
| Required:       | ✓ Yes

## Examples

```bash
playground config ccloud-api-key-expiration-days 90
```

```bash
playground config ccloud-api-key-expiration-days 0
```


