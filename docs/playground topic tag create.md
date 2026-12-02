# playground topic tag create

🆕 Create a tag definition

## Usage

```bash
playground topic tag create [OPTIONS]
```

## Options

#### `--tag TAG`

🏷️ Tag name (letters, digits and underscores, starting with a letter)

| Attributes      | &nbsp;
|-----------------|-------------
| Required:       | ✓ Yes

#### `--description DESCRIPTION`

📝 Tag description

| Attributes      | &nbsp;
|-----------------|-------------
| Default Value:  | ``

#### `--entity-types ENTITY-TYPES`

🧩 Comma-separated entity types the tag applies to: kafka_topic,  
sr_field, sr_schema, sr_record, cf_entity (any Confluent Cloud  
entity)… Use kafka_topic,sr_field to tag topics and schema fields.

| Attributes      | &nbsp;
|-----------------|-------------
| Default Value:  | `kafka_topic`

#### `--verbose, -v`

🐞 Show command being ran.

## Examples

```bash
playground topic tag create --tag PII --description "Personally identifiable information"
```

```bash
playground topic tag create --tag PII --entity-types kafka_topic,sr_field
```


