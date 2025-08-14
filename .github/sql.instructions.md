---
applyTo: "prompts/**/*.sql"
---
Your goal is to write an SQL query that retrieves data from Canvas Data 2 via the DAP (Data Access Platform) schema. Take the input from the user and generate an SQL query that meets their requirements.

* Use the schema and tables defined in the [DAP Schema](./llms.md) and do not follow external links for additional information.
* Use GoogleSQL syntax for querying data hosted on [BigQuery](https://cloud.google.com/bigquery/docs/introduction-sql)
* Do not use database names or prefixes, only use the table names as defined in the SAP schema.
* Always use the Canvas namespace, do not prefix table names with the dataset name.

Update the txt file in the corresponding folder following the [TXT guidelines](./txt.instructions.md).