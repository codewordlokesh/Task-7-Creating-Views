# Task 7 - Creating Views in SQL

## Objective
The goal of this task is to understand how to create and use SQL Views for data abstraction and reusability.

## Files
- `views.sql` → Contains all the view creation queries and usage examples.

## Views Created
1. **book_with_publisher** → Displays books with their publishers.
2. **book_details** → Displays books with publisher and category.
3. **books_per_category** → Shows the number of books in each category.
4. **recent_books** → Shows books published after 2020 (updatable view).

## Key Learnings
- Views help in abstraction and security.
- Complex queries can be reused with views.
- Some views can be updated, depending on database rules.
- Aggregations can be simplified using views.

## How to Run
1. Open `views.sql` in MySQL Workbench or SQLite.
2. Run the `CREATE VIEW` queries.
3. Test with `SELECT` statements.
