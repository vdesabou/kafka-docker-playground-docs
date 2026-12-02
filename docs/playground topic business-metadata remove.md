# playground topic business-metadata remove

🧽 Remove a business metadata definition (and its values) from a topic

## Usage

```bash
playground topic business-metadata remove [OPTIONS]
```

## Options

#### `--topic, -t TOPIC`

🗳 Topic name

| Attributes      | &nbsp;
|-----------------|-------------
| Required:       | ✓ Yes

#### `--name NAME`

📇 Business metadata definition name (letters, digits and underscores, starting with a letter)

| Attributes      | &nbsp;
|-----------------|-------------
| Required:       | ✓ Yes

#### `--verbose, -v`

🐞 Show command being ran.

## Examples

```bash
playground topic business-metadata remove --topic orders --name Team
```


