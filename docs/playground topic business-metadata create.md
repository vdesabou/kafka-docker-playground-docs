# playground topic business-metadata create

🆕 Create a business metadata definition, applicable to topics

## Usage

```bash
playground topic business-metadata create [OPTIONS]
```

## Options

#### `--name NAME`

📇 Business metadata definition name (letters, digits and underscores, starting with a letter)

| Attributes      | &nbsp;
|-----------------|-------------
| Required:       | ✓ Yes

#### `--attribute ATTRIBUTE`

🔤 Attribute name (string, optional)

🎓 Tip: pass several attributes by specifying `--attribute` multiple times

| Attributes      | &nbsp;
|-----------------|-------------
| Required:       | ✓ Yes
| Repeatable:     |  ✓ Yes

#### `--description DESCRIPTION`

📝 Description

| Attributes      | &nbsp;
|-----------------|-------------
| Default Value:  | ``

#### `--verbose, -v`

🐞 Show command being ran.

## Examples

```bash
playground topic business-metadata create --name Team --attribute teamName --attribute slackChannel
```


