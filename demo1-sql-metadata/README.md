# Demo 1: SQL with Fake Metadata (~6 min)

## Goal
Show that Copilot can generate DDL, seed data, and complex queries
just by reading a metadata comment file as context.

---

## Before the Demo
1. Open VS Code with this repo
2. Have Copilot Chat panel open
3. Have `metadata.sql` ready to show

---

## Live Demo Steps

### Step 1: Show the metadata file
Open `metadata.sql` and tell the audience:
> "This is just SQL comments describing our schema — table names, columns,
> types, and relationships. There's no actual database. Let's see what
> Copilot can do with this."

### Step 2: Generate tables
Open Copilot Chat, attach `metadata.sql` as context, and type:

```
Based on this metadata, create all the tables with proper constraints and foreign keys
```

Compare what Copilot generates with `01_create_tables.sql` (your backup).

### Step 3: Generate seed data
In Copilot Chat:

```
Now insert 10 realistic products across 5 categories with suppliers and inventory
```

Compare with `02_seed_data.sql`.

### Step 4: Generate queries (the wow moment)
Ask Copilot to write queries live. Try these one at a time:

**Easy:**
```
Find all products that are below their reorder level with supplier contact info
```

**Medium:**
```
Show products that recently had price drops and are also low in stock
```

**Hard:**
```
Rank suppliers by total stock value across all their products
```

Compare with `03_queries.sql` for reference answers.

---

## If Something Goes Wrong
- All generated SQL is pre-built in `01_create_tables.sql`, `02_seed_data.sql`, `03_queries.sql`
- Just open the backup file and say "here's what Copilot generated earlier"

---

## Talking Points
- Copilot understood the relationships (FKs, JOINs) from comments alone
- It generated realistic data that respects constraints
- The complex query used JOINs, aggregations, and sorting — all from plain English
- This works the same for any SQL dialect (MySQL, SQL Server, etc.)
