# playground account gcp check

🩺 Check that the stored GCP key works for the GCP examples

Logs in with the service account key exactly like a connector does  
(OAuth JWT bearer, key from `GCP_KEYFILE_CONTENT`, else  
~/.config/kafka-docker-playground/gcp-keyfile.json), explains a  
rejection, then calls each API the examples use (Cloud Storage, Pub/Sub,  
BigQuery, Spanner, Bigtable, Firestore, Cloud Functions, Dataproc,  
Realtime Database) and the project permissions some of them need. Each  
failure says whether the API is disabled, billing is off or a role is  
missing, and which examples it breaks. It also warns when the default  
Realtime Database is readable without authentication (the firebase  
examples don't need open rules). With ADC (no service account key), it  
also lists the examples whose connector refuses ADC.

With `--example` (what `playground run` does before a GCP example), a  
service_account keyfile.json of the example folder is used like the  
example does, and only that example counts: with ADC, an example whose  
connector refuses ADC fails the check.

Read-only, needs neither Docker nor gcloud, takes a few seconds.

Exits with 1 when the key can't log in, or when `--example` can't run with it.

## Usage

```bash
playground account gcp check [OPTIONS]
```

## Options

#### `--project, -p PROJECT`

🗂️ Project id

Default: `GCP_PROJECT` (environment, then secrets store), else the only  
project the account can see.

#### `--keyfile KEYFILE`

📄 Service account key file to check instead of the stored one (e.g. an example's keyfile.json)

#### `--example EXAMPLE`

📄 Check only what this example needs (path of its .sh)

## Examples

```bash
playground account gcp check
```

```bash
playground account gcp check --example ccloud/fm-gcp-gcs-sink/fully-managed-gcs-sink.sh
```

```bash
playground account gcp check --keyfile connect/connect-gcp-gcs-sink/keyfile.json
```


