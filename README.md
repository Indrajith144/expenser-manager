# Expenser

A small desktop expense tracker in Java (Swing + SQLite).

## Run
Requires a JDK (17+). From this folder:

    build.bat
    run.bat

The database file `expenser.db` is created on first run.

## Features
- Add expenses (amount, category, date, note) and delete them
- Filter by month
- Totals per category and overall
- Monthly budget with an over-budget warning (shown when a single month is selected)

## Structure
- `Main` starts the window
- `MainFrame` the window: form, table, filter, budget
- `SummaryPanel` category totals and budget message
- `ExpenseDao` all database code (SQL)
- `Expense` the data record
