# playground topic business-metadata set

✍️ Set the attribute values of a business metadata definition on a topic

Creates the values the first time, updates them afterwards.

## Usage

```bash
playground topic business-metadata set [OPTIONS]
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

#### `--value VALUE`

🔤 Attribute value, as `<attribute>`=`<value>`

🎓 Tip: pass several values by specifying `--value` multiple times

| Attributes      | &nbsp;
|-----------------|-------------
| Required:       | ✓ Yes
| Repeatable:     |  ✓ Yes

#### `--verbose, -v`

🐞 Show command being ran.

## Examples

```bash
playground topic business-metadata set --topic orders --name Team --value teamName=payments --value slackChannel=payments-oncall
```


