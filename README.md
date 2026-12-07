<h1 align="center">🗄️ Data Digger</h1>
<p align="center"><i>Dig deep into your data — an E-Commerce SQL project built with MySQL</i></p>

<p align="center">
  <img src="https://img.shields.io/badge/MySQL-4479A1?style=for-the-badge&logo=mysql&logoColor=white" alt="MySQL"/>
  <img src="https://img.shields.io/badge/SQL-CRUD%20%7C%20Aggregates-orange?style=for-the-badge" alt="SQL"/>
  <img src="https://img.shields.io/badge/Tables-4-blue?style=for-the-badge" alt="Tables"/>
</p>

---

## 📌 About the Project

**Data Digger** is a practical SQL project that gives hands-on experience in managing a MySQL database. It designs a structured relational database for an **E-Commerce Store** and then "digs" business answers out of it, such as who ordered what, which product sells the most and how much revenue was earned.

**Author:** Tanvi Hirapara  
**Institute:** Red & White Skill Education

---

## 🎯 Objective

- Design a structured relational database with proper table relationships
- Enforce data integrity using **Primary Keys** and **Foreign Keys**
- Perform **CRUD** operations (Create, Read, Update, Delete)
- Filter and sort data using `WHERE`, `BETWEEN`, `ORDER BY` and `LIMIT`
- Summarise data using `MAX`, `MIN`, `AVG`, `SUM`, `COUNT` and `GROUP BY`

---

## 🧩 Entity Relationship Diagram

```mermaid
erDiagram
    CUSTOMERS ||--o{ ORDERS : places
    ORDERS ||--|{ ORDERDETAILS : contains
    PRODUCTS ||--o{ ORDERDETAILS : "is sold in"

    CUSTOMERS {
        int CustomerID PK
        varchar Name
        varchar Email
        varchar Address
    }
    ORDERS {
        int OrderID PK
        int CustomerID FK
        date OrderDate
        decimal TotalAmount
    }
    PRODUCTS {
        int ProductID PK
        varchar ProductName
        decimal Price
        int Stock
    }
    ORDERDETAILS {
        int OrderDetailID PK
        int OrderID FK
        int ProductID FK
        int Quantity
        decimal Subtotal
    }
```

One customer can place many orders, one order can contain many order-detail rows, and one product can appear in many order-detail rows.

---

## 🧱 Database Schema

**Database name:** `Data_Digger`

### Customers

| Column | Data Type | Key | Description |
|--------|-----------|-----|-------------|
| CustomerID | INT | 🔑 PK | Unique customer ID |
| Name | VARCHAR(50) | | Customer name |
| Email | VARCHAR(100) | | Email address |
| Address | VARCHAR(100) | | City / address |

### Orders

| Column | Data Type | Key | Description |
|--------|-----------|-----|-------------|
| OrderID | INT | 🔑 PK | Unique order ID |
| CustomerID | INT | 🔗 FK → Customers | Who placed the order |
| OrderDate | DATE | | Date of the order |
| TotalAmount | DECIMAL(10,2) | | Order total in ₹ |

### Products

| Column | Data Type | Key | Description |
|--------|-----------|-----|-------------|
| ProductID | INT | 🔑 PK | Unique product ID |
| ProductName | VARCHAR(50) | | Product name |
| Price | DECIMAL(10,2) | | Price in ₹ |
| Stock | INT | | Units available |

### OrderDetails

| Column | Data Type | Key | Description |
|--------|-----------|-----|-------------|
| OrderDetailID | INT | 🔑 PK | Unique line-item ID |
| OrderID | INT | 🔗 FK → Orders | Parent order |
| ProductID | INT | 🔗 FK → Products | Product ordered |
| Quantity | INT | | Units ordered |
| Subtotal | DECIMAL(10,2) | | Line total in ₹ |

---

## 📂 Project Structure

```
Data_Digger/
├── Data_Digger.sql   # Complete SQL script (tables, sample data, queries)
├── output.txt        # Terminal output from running the script
└── README.md         # Project documentation
```

---

## ⚙️ How to Run

1. Install **MySQL** and open the MySQL command line client.
2. Run the script:

```sql
source D:/Data_Digger/Data_Digger.sql
```

3. The script drops and recreates the `Data_Digger` database, creates all tables, inserts sample data and runs every query.

---

## 📝 Queries Performed

### 1️⃣ Customers Table

| # | Task | SQL Used | Result |
|---|------|----------|--------|
| 1 | Insert 5 sample customers | `INSERT INTO` | 5 rows added |
| 2 | Retrieve all customer details | `SELECT *` | All customers shown |
| 3 | Update a customer's address | `UPDATE ... WHERE` | `aryan` moved to Mumbai |
| 4 | Delete a customer by CustomerID | `DELETE ... WHERE` | CustomerID 5 (kapil) removed |
| 5 | Display customers named `'Alice'` | `WHERE Name = 'Alice'` | Empty set (no such customer) |

### 2️⃣ Orders Table

| # | Task | SQL Used | Result |
|---|------|----------|--------|
| 1 | Insert 5 sample orders | `INSERT INTO` | 5 rows added |
| 2 | Orders of a specific customer | `WHERE CustomerID = 1` | Orders 101 and 105 |
| 3 | Update an order's total amount | `UPDATE ... WHERE` | Order 102 changed to ₹30,000 |
| 4 | Delete an order using OrderID | `DELETE ... WHERE` | Order 104 removed |
| 5 | Orders placed in the last 30 days | `CURDATE() - INTERVAL 30 DAY` | Depends on run date |
| 6 | Highest order amount | `MAX()` | ₹30,000.00 |
| 7 | Lowest order amount | `MIN()` | ₹12,000.00 |
| 8 | Average order amount | `AVG()` | ₹19,750.00 |

### 3️⃣ Products Table

| # | Task | SQL Used | Result |
|---|------|----------|--------|
| 1 | Insert 5 sample products | `INSERT INTO` | 5 rows added |
| 2 | Products sorted by price (high to low) | `ORDER BY Price DESC` | Laptop first, Mouse last |
| 3 | Update a product's price | `UPDATE ... WHERE` | Mouse changed to ₹600 |
| 4 | Delete a product if out of stock | `DELETE ... WHERE Stock = 0` | Headphones removed |
| 5 | Products priced ₹500 to ₹2000 | `BETWEEN 500 AND 2000` | Mouse, Keyboard |
| 6 | Most expensive product | `MAX()` | Laptop, ₹45,000.00 |
| 7 | Cheapest product | `MIN()` | Mouse, ₹600.00 |

### 4️⃣ OrderDetails Table

| # | Task | SQL Used | Result |
|---|------|----------|--------|
| 1 | Insert 5 sample records | `INSERT INTO` | 5 rows added |
| 2 | Details of a specific order | `WHERE OrderID = 101` | 2 rows |
| 3 | Total revenue from all orders | `SUM(Subtotal)` | ₹1,12,200.00 |
| 4 | Top 3 most ordered products | `GROUP BY` + `ORDER BY` + `LIMIT 3` | Mouse (8), Laptop (2), Keyboard (2) |
| 5 | Times each product was sold | `COUNT(*)` + `GROUP BY` | Mouse in 2 orders, others in 1 |

---

## 📊 Final Table Data

**Customers**

| CustomerID | Name | Email | Address |
|-----------:|------|-------|---------|
| 1 | Tanvi | tanvi@gmail.com | Junagadh |
| 2 | aryan | aryan@gmail.com | Mumbai |
| 3 | bansi | bansi@gmail.com | Ahmedabad |
| 4 | viral | viral@gmail.com | Surat |

**Orders**

| OrderID | CustomerID | OrderDate | TotalAmount |
|--------:|-----------:|-----------|------------:|
| 101 | 1 | 2026-12-01 | 15000.00 |
| 102 | 2 | 2026-12-02 | 30000.00 |
| 103 | 3 | 2026-12-03 | 12000.00 |
| 105 | 1 | 2026-12-05 | 22000.00 |

**Products**

| ProductID | ProductName | Price | Stock |
|----------:|-------------|------:|------:|
| 1 | Laptop | 45000.00 | 10 |
| 2 | Mouse | 600.00 | 25 |
| 3 | Keyboard | 1200.00 | 15 |
| 4 | Monitor | 15000.00 | 8 |

**OrderDetails**

| OrderDetailID | OrderID | ProductID | Quantity | Subtotal |
|--------------:|--------:|----------:|---------:|---------:|
| 1 | 101 | 1 | 2 | 90000.00 |
| 2 | 101 | 2 | 3 | 1800.00 |
| 3 | 102 | 3 | 2 | 2400.00 |
| 4 | 103 | 4 | 1 | 15000.00 |
| 5 | 103 | 2 | 5 | 3000.00 |

---

## 💡 Business Insights

- The highest-value order is **Order 102** at ₹30,000, and the average order value is ₹19,750.
- The **Laptop** earns the most revenue (₹90,000 from 2 units).
- The **Mouse** is ordered the most, with 8 units across 2 orders.
- Total revenue from order details is **₹1,12,200**.
- **Tanvi** (CustomerID 1) has placed the most orders (2).

---

## 📌 Assumptions

- Order dates are in **December 2026**, so the "last 30 days" query returns rows only when the script is run within 30 days of those dates (it returned no rows in `output.txt`).
- `'Alice'` is not in the sample data, so that query intentionally returns an **empty set**.
- Deleting Customer 5 and Product 5 is safe because no orders or order details reference them.
- Order 104 has no rows in `OrderDetails`, so deleting it does not break the foreign key.
- `TotalAmount` in `Orders` is sample data and is not auto-calculated from `OrderDetails`.
- Currency is assumed to be Indian Rupees (₹).

---

## 🚀 Future Scope

- Add `ON DELETE CASCADE` to foreign keys for safe deletion of parent records.
- Use a trigger to auto-update `TotalAmount` from `OrderDetails`.
- Add JOIN-based reports such as customer-wise spending.
- Add indexes on `Email` and `OrderDate` for faster searches.

---

## 🛠️ Tech Stack

**Database:** MySQL  |  **Language:** SQL  |  **Tool:** MySQL Command Line Client

---

## 👤 Author

**Tanvi Hirapara**  
Red & White Skill Education, SQL Project  
GitHub: _your-github-link_

<p align="center"><i>"Quality is our Motto — Shaping skills for scaling higher!"</i></p>
