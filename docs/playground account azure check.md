# playground account azure check

🩺 Check that the login of the Azure examples works

Logs in with `AZ_CLIENT_ID`, `AZ_CLIENT_SECRET` and `AZ_TENANT_ID` exactly like  
the examples do (client credentials) when they are stored, else gets a  
token from your own az login, which the examples then reuse. Explains a  
rejection, then checks the subscription `AZURE_SUBSCRIPTION_NAME`, the roles  
of that login on it, the resource providers the examples use, and the  
resource groups your examples left behind. In CI only, it also checks  
the extra service principals (AZURE_LOGS_\*, AZURE_DATALAKE_\*,  
AZURE_COGNITIVE_\*) when they are set: locally the examples ignore them  
and create their own Entra app.

With `--example` (what `playground run` does before an Azure example),  
only what that example needs counts: the resource providers of the  
services it creates, the RBAC Administrator role when it assigns roles,  
and a service principal when its connector authenticates with  
`AZ_CLIENT_SECRET` (your az login is not enough there).

Read-only, takes a few seconds. Needs az only without a service  
principal, never Docker.

Exits with 1 when the login can't get a token. When your az session  
has expired (sign-in frequency of the tenant, MFA), it offers to run  
az login `--tenant` `<tenant>` in an interactive terminal, then checks  
again (playground run calls this check before starting an example).

## Usage

```bash
playground account azure check [OPTIONS]
```

## Options

#### `--subscription, -s SUBSCRIPTION`

🗂️ Subscription name (stored as `AZURE_SUBSCRIPTION_NAME`)

Default: `AZURE_SUBSCRIPTION_NAME` (environment, then secrets store),  
else the only subscription the account can see.

#### `--example EXAMPLE`

📄 Check only what this example needs (path of its .sh)

## Examples

```bash
playground account azure check
```

```bash
playground account azure check --example connect/connect-azure-blob-storage-sink/azure-blob-storage-sink.sh
```


