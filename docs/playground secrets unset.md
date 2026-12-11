# playground secrets unset

🗑️ Remove a stored credential

The value goes too, not only the reference: the keychain entry is  
deleted, the 1Password item is archived.

A secret pointed at with `playground secrets link` is left untouched,  
since it belongs to you and not to the playground.

🐙 When the config key secrets.github-repo is set (the repository  
`playground secrets set` pushes to), the name is also removed from the  
GitHub Actions secrets and variables of that repository, even when it  
was no longer in the local store. Not from CI, nor when  
`PLAYGROUND_SECRETS_DIR` points at another store.

| Attributes       | &nbsp;
|------------------|-------------
| Alias:           | delete, rm

## Usage

```bash
playground secrets unset NAME [OPTIONS]
```

## Arguments

#### `NAME`

🔑 Environment variable name

| Attributes      | &nbsp;
|-----------------|-------------
| Required:       | ✓ Yes

## Options

#### `--profile PROFILE`

🗂️ Secrets profile to use (default is the active one)

#### `--keep-github`

🐙 Only remove it locally, leave the copy in the GitHub repository of  
secrets.github-repo

## Examples

```bash
playground secrets unset SALESFORCE_PASSWORD
```

```bash
playground secrets unset SALESFORCE_PASSWORD --keep-github
```


