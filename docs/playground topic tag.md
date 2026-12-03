# playground topic tag

🏷️ Stream Catalog tags (Confluent Cloud only)

Tag definitions live in the Stream Catalog of the environment, served  
by the Schema Registry endpoint. Create a tag once, then assign it to  
topics (or to a field of their value schema, with `--field`) and search  
them by tag.

- **list**: tag definitions
- **create**: create a tag definition
- **delete**: delete a tag definition
- **add**: assign a tag to a topic or a schema field
- **remove**: remove a tag from a topic or a schema field
- **show**: tags assigned to a topic or a schema field
- **search**: topics (or schema fields) having a tag

🎓 Tip: a newly created topic or schema can take a minute to show up in  
the Stream Catalog before a tag can be assigned to it.

## Usage

```bash
playground topic tag COMMAND
```

## Commands

- [add](playground%20topic%20tag%20add) - 🏷️ Assign a tag to a topic
- [create](playground%20topic%20tag%20create) - 🆕 Create a tag definition
- [delete](playground%20topic%20tag%20delete) - ❌ Delete a tag definition
- [list](playground%20topic%20tag%20list) - 🏷️ List tag definitions
- [remove](playground%20topic%20tag%20remove) - 🧽 Remove a tag from a topic
- [search](playground%20topic%20tag%20search) - 🔎 Search topics (or schema fields) having a tag
- [show](playground%20topic%20tag%20show) - 🔎 Show tags assigned to a topic


