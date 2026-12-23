# playground account ccloud setup

🏗️ Create (or complete) your personal environment and clusters, and store them in a secrets profile

For an organization shared by a team, or your own: rather than a cluster  
created on every run, or a team cluster where everybody's topics collide,  
you get, in the organization your confluent CLI is logged into:

🌐 an environment pg-`<user>` (Stream Governance essentials)  
🎰 one Basic cluster pg-`<user>`-`<cloud>` per `--cloud` (aws, gcp, azure,  
and databricks only when asked)  
🔑 one Kafka API key per cluster and one Schema Registry API key, owned  
by you (no service account)

and the secrets profile (`--profile`, default: the active one) gets  
ENVIRONMENT, `SCHEMA_REGISTRY_CREDS`, AWS_ / GCP_ / `AZURE_CLUSTER_NAME`,  
_CLOUD, _REGION, _CREDS, and CLUSTER_\* for `--default-cloud`: what  
`playground run` loads for the fully managed examples (fm-aws-\* on the  
AWS cluster, fm-gcp-\* on the GCP one, fm-azure-\* on the Azure one, the  
others on `--default-cloud`).

Run it again any time: what exists is reused (same names), API keys  
already stored in the profile are kept when they still belong to the  
cluster and don't expire within 31 days, and only what is missing is  
created. `--dry-run` shows the plan. New keys expire after  
`playground config ccloud-api-key-expiration-days` days (60 by default).

🔁 `--rotate-keys` replaces every stored key (the Kafka key of each `--cloud`  
cluster, the Schema Registry key, and `CONFLUENT_CLOUD_API_KEY` and  
`AUDIT_LOG_CLUSTER_API_KEY` when the profile has them, with their secrets)  
with a new expiring one, for the same resource and owner, also pushed  
to the GitHub Actions secrets when secrets.github-repo is set: to move  
keys created without an expiration to rotated ones, or after a key was  
exposed. The old keys are not deleted (a running environment or CI may  
still use them): the command prints the 'confluent api-key delete' to  
run once nothing uses them anymore.

Names matter for the cleanup: 'cloud-resources cleanup `--resource` ccloud'  
deletes all the topics of clusters named pg-`<user>`-\* (yours), never the  
clusters, and never the environment pg-`<user>` nor the keys stored here.

🌙 Next: `playground cloud-resources nightly-cleanup enable` deletes, every  
night, the connectors your examples leave running (your clusters are kept).

🎓 Tip: one profile per organization (`--profile` `<org>`), then 'playground  
secrets profile `<name>`' to switch, and 'confluent login `--organization`  
`<id>` `--save`' for the confluent CLI.

## Usage

```bash
playground account ccloud setup [OPTIONS]
```

## Dependencies

#### *confluent*

visit https://docs.confluent.io/confluent-cli/current/overview.html to install

## Options

#### `--cloud CLOUD`

🌤️ Cloud provider of a cluster to create (repeat it for several)

databricks is never created by default: an AWS cluster  
pg-`<user>`-databricks (`--databricks-region`, default us-east-2) stored as  
AWS_DATABRICKS_CLUSTER_\*, the cluster of fm-databricks-delta-lake-sink.  
Add it with `--cloud` databricks (alone, the other clusters are kept).

| Attributes      | &nbsp;
|-----------------|-------------
| Repeatable:     |  ✓ Yes
| Default Value:  | `aws`, `gcp`, `azure`
| Allowed Values: | `aws`, `gcp`, `azure`, `databricks`

#### `--aws-region REGION`

🗺️ Region of the AWS cluster (default: `AWS_REGION`, exported or in the profile, else eu-west-2)

Examples that need a given region stop when the cluster is elsewhere:  
keep `AWS_REGION` equal to it.

#### `--gcp-region REGION`

🗺️ Region of the GCP cluster (default: europe-west2)

#### `--azure-region REGION`

🗺️ Region of the Azure cluster (default: `AZURE_REGION`, exported or in the profile, else westeurope)

#### `--databricks-region REGION`

🗺️ Region of the Databricks cluster, with `--cloud` databricks (default: us-east-2)

#### `--default-cloud CLOUD`

🎯 Cluster used by the examples that need no specific cloud (CLUSTER_\*), default: the first `--cloud` (not databricks)

| Attributes      | &nbsp;
|-----------------|-------------
| Allowed Values: | `aws`, `gcp`, `azure`

#### `--environment-name NAME`

🌐 Name of the environment (default: pg-`<user>`)

#### `--profile PROFILE`

🗂️ Secrets profile to write (default: the active one)

#### `--dry-run`

🔎 Show what would be created and stored, without creating nor storing anything

#### `--rotate-keys`

🔁 Replace every stored API key (Kafka key of each `--cloud` cluster, Schema Registry key, `CONFLUENT_CLOUD_API_KEY`, `AUDIT_LOG_CLUSTER_API_KEY`) with a new expiring one; the old keys are kept until you delete them (the command prints how)

## Examples

```bash
playground account ccloud setup --dry-run
```

```bash
playground account ccloud setup --rotate-keys --dry-run
```

```bash
playground account ccloud setup --rotate-keys --cloud aws --cloud gcp --cloud azure --cloud databricks
```

```bash
playground account ccloud setup --profile emea --cloud aws --cloud azure
```

```bash
playground account ccloud setup --cloud gcp --gcp-region europe-west1 --default-cloud gcp
```

```bash
playground account ccloud setup --cloud databricks
```


