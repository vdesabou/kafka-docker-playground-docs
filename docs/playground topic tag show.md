# playground topic tag show

🔎 Show tags assigned to a topic

## Usage

```bash
playground topic tag show [OPTIONS]
```

## Options

#### `--topic, -t TOPIC`

🗳 Topic name

| Attributes      | &nbsp;
|-----------------|-------------
| Required:       | ✓ Yes

#### `--field FIELD`

🧬 Field of the latest value schema of the topic (subject  
`<topic>`-value), instead of the topic itself

#### `--verbose, -v`

🐞 Show command being ran.

## Examples

```bash
playground topic tag show --topic pageviews
```

```bash
playground topic tag show --topic pageviews --field userid
```


