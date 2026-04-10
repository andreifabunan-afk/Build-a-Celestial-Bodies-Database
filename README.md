# Universe Database Project

This project sets up a PostgreSQL database called "universe" for the freeCodeCamp Relational Database certification.

## Project Structure

- `universe.sql` - SQL script containing the database schema and sample data
- `setup.sh` - Bash script to create the database and populate it
- `queries.sql` - Example SQL queries to explore the database
- `README.md` - This documentation file

## Requirements

- PostgreSQL installed and running
- Access to psql with user `freecodecamp`

## Setup Instructions

1. Ensure PostgreSQL is running on your system.

2. Run the setup script:
   ```bash
   ./setup.sh
   ```

   This will:
   - Create the `universe` database
   - Create all required tables
   - Insert sample data

3. Connect to the database:
   ```bash
   psql --username=freecodecamp --dbname=universe
   ```

4. Try some example queries from `queries.sql` to explore the data.

## Database Schema

The database contains the following tables:

- `galaxy_type` - Classifications for galaxies
- `galaxy` - Galaxy information (6 entries)
- `star` - Star information with foreign key to galaxy (6 entries)
- `planet_type` - Classifications for planets
- `planet` - Planet information with foreign key to star (12 entries)
- `moon` - Moon information with foreign key to planet (24 entries)

## Requirements Met

- ✅ Database named "universe"
- ✅ Tables: galaxy, star, planet, moon (plus additional tables for completeness)
- ✅ Primary keys with auto-increment
- ✅ Name columns as VARCHAR
- ✅ Foreign key relationships
- ✅ Required data types: INT, NUMERIC, TEXT, BOOLEAN
- ✅ Constraints: NOT NULL, UNIQUE
- ✅ Minimum row counts: galaxy (6), star (6), planet (12), moon (20+)

## Saving Your Progress

To save a dump of your database:

```bash
pg_dump -cC --inserts -U freecodecamp universe > universe.sql
```

This creates a backup file that can be used to recreate the database.