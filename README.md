# BSAN 726: Enterprise Data Management

This is code from a class I took at the University of Kansas in Fall 2026. The class covered how to clean data, store it and get it ready to use.

## What's in here

| File | What it does |
|---|---|
| `sales_data_warehouse.sql` | Builds a small star schema in Oracle and checks that it matches the original database |
| `trade_network_queries.cypher` | Looks at trade between countries in Neo4j |
| `wildlife_strikes_spark.ipynb` | Explores the 2018 FAA wildlife strike data in Spark |

## Blog posts

- [How Two Typos Hid Over $30,000 in Sales](https://medium.com/@massimo.smaldino/how-two-typos-hid-33-582-in-sales-c13f9f7eb885)
- [What 38,187 NFL Plays Taught Me About Databases](https://medium.com/@massimo.smaldino/what-38-187-nfl-plays-taught-me-about-databases-d0f622ca7280)

The Midwest sales example in the first post comes from `sales_data_warehouse.sql`.

## Notes

- The class sales database isn't included, so the SQL file is here to read and won't run on its own.
- The other two files use public data that loads from a link.
- I used AI (Claude Code) to help write this code, then ran it myself and checked the results.
