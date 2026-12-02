# playground topic business-metadata search

🔎 Search topics whose attribute value starts with a prefix

Only a prefix search on string attributes is supported by the catalog.

## Usage

```bash
playground topic business-metadata search [OPTIONS]
```

## Options

#### `--name NAME`

📇 Business metadata definition name (letters, digits and underscores, starting with a letter)

| Attributes      | &nbsp;
|-----------------|-------------
| Required:       | ✓ Yes

#### `--attribute ATTRIBUTE`

🔤 Attribute name

| Attributes      | &nbsp;
|-----------------|-------------
| Required:       | ✓ Yes

#### `--value VALUE`

🔤 Value prefix

| Attributes      | &nbsp;
|-----------------|-------------
| Required:       | ✓ Yes

#### `--verbose, -v`

🐞 Show command being ran.

## Examples

```bash
playground topic business-metadata search --name Team --attribute teamName --value pay
```


