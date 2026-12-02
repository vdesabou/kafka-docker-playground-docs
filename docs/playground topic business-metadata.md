# playground topic business-metadata

📇 Stream Catalog business metadata (Confluent Cloud only)

A business metadata definition is a named set of string attributes  
(team, slack channel, owner email…) stored in the Stream Catalog of the  
environment, served by the Schema Registry endpoint. Create the  
definition once, then set its attribute values on topics and search  
topics by attribute value.

Needs the Stream Governance Advanced package of the environment  
(Essentials: HTTP 403).

- **list**: business metadata definitions
- **create**: create a definition with its attributes
- **delete**: delete a definition
- **set**: set the attribute values of a definition on a topic
- **remove**: remove a definition (and its values) from a topic
- **show**: business metadata of a topic
- **search**: topics whose attribute value starts with a prefix

🎓 Tip: a newly created topic can take a minute to show up in the  
Stream Catalog before business metadata can be set on it.

## Usage

```bash
playground topic business-metadata COMMAND
```

## Commands

- [create](playground%20topic%20business-metadata%20create) - 🆕 Create a business metadata definition, applicable to topics
- [delete](playground%20topic%20business-metadata%20delete) - ❌ Delete a business metadata definition
- [list](playground%20topic%20business-metadata%20list) - 📇 List business metadata definitions
- [remove](playground%20topic%20business-metadata%20remove) - 🧽 Remove a business metadata definition (and its values) from a topic
- [search](playground%20topic%20business-metadata%20search) - 🔎 Search topics whose attribute value starts with a prefix
- [set](playground%20topic%20business-metadata%20set) - ✍️ Set the attribute values of a business metadata definition on a topic
- [show](playground%20topic%20business-metadata%20show) - 🔎 Show the business metadata of a topic


