# Module 5 – SQL & Database
## Customer Order Tracking System

This ZIP contains the SQL solution for Module 5 from the supplied assignment document.

### Files
- `Module5_Customer_Order_Tracking.sql` – creates the Customers and Orders tables, inserts the assignment's sample data, and contains the three required queries.
- `README.txt` – this guide.

### How to run
1. Open SQL Server Management Studio, Azure Data Studio, or another SQL client connected to your database.
2. Run `Module5_Customer_Order_Tracking.sql` in a new/empty database.
3. Review the result sets for Task 1, Task 2, and Task 3.

The script uses standard SQL features (CREATE TABLE, INSERT, INNER JOIN, LEFT JOIN, GROUP BY, and COALESCE). If you rerun it in the same database, remove the existing tables first or use a fresh database.

### Expected results with the supplied sample data
- Task 1: 4 placed orders.
- Task 2: Karthik (CustomerID 3) is returned as the only inactive customer.
- Task 3:
  - Arjun: 2 orders, 3700.00 spent
  - Priya: 1 order, 4500.00 spent
  - Karthik: 0 orders, 0.00 spent
  - Divya: 1 order, 800.00 spent
