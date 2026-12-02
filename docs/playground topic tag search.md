# playground topic tag search

🔎 Search topics (or schema fields) having a tag

## Usage

```bash
playground topic tag search [OPTIONS]
```

## Options

#### `--tag TAG`

🏷️ Tag name

| Attributes      | &nbsp;
|-----------------|-------------
| Required:       | ✓ Yes

#### `--fields`

🧬 Search the schema fields having the tag, instead of the topics

#### `--verbose, -v`

🐞 Show command being ran.

## Examples

```bash
playground topic tag search --tag PII
```

```bash
playground topic tag search --tag PII --fields
```


