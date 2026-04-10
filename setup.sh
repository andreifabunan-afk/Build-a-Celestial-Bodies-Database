#!/bin/bash

# Universe Database Setup Script
# This script creates the universe database and populates it with data

echo "Setting up the Universe database..."

# Create the database
echo "Creating database 'universe'..."
psql --username=freecodecamp --dbname=postgres -c "CREATE DATABASE universe;"

# Check if database creation was successful
if [ $? -eq 0 ]; then
    echo "Database created successfully."
else
    echo "Error creating database. Please check PostgreSQL is running and user has permissions."
    exit 1
fi

# Run the SQL script to create tables and insert data
echo "Creating tables and inserting data..."
psql --username=freecodecamp --dbname=universe -f universe.sql

# Check if SQL execution was successful
if [ $? -eq 0 ]; then
    echo "Tables created and data inserted successfully."
    echo "Setup complete! You can now connect to the database with:"
    echo "psql --username=freecodecamp --dbname=universe"
else
    echo "Error executing SQL script. Please check the universe.sql file."
    exit 1
fi

echo "Universe database setup completed successfully!"