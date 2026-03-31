# 🔑 1. What are Keys in DBMS

Keys are used to **identify records uniquely and connect tables** in a database.

---

## 🟢 2. PRIMARY KEY

### ✅ Definition

A **Primary Key** is a column (or set of columns) that **uniquely identifies each row** in a table and **cannot be NULL**. ([GeeksforGeeks][2])

### 📌 Example

Table: STUDENT

| ID (PK) | Name  | Email                             |
| ------- | ----- | --------------------------------- |
| 1       | Rahul | [r@gmail.com](mailto:r@gmail.com) |
| 2       | Priya | [p@gmail.com](mailto:p@gmail.com) |

👉 Here, `ID` = Primary Key (unique + no NULL)

---

### 👍 Advantages

* Ensures **uniqueness of data**
* No duplicate records allowed
* Faster searching (indexed) ([GeeksforGeeks][2])
* Helps create relationships (used in foreign key)

### 👎 Disadvantages

* Only **one primary key per table**
* Cannot contain NULL
* Hard to change later (affects other tables)

---

### 🧠 When to Use

* When you need a **main identifier**
* Example:

  * Student → Student_ID
  * Employee → Emp_ID

---

## 🔵 3. FOREIGN KEY

### ✅ Definition

A **Foreign Key** is a column that **links one table to another table’s primary key**. ([GeeksforGeeks][3])

---

### 📌 Example

Table: STUDENT

| ID (PK) | Name  |
| ------- | ----- |
| 1       | Rahul |
| 2       | Priya |

Table: COURSE

| Course_ID | Student_ID (FK) |
| --------- | --------------- |
| C1        | 1               |
| C2        | 2               |

👉 `Student_ID` in COURSE is a **Foreign Key** referencing STUDENT.ID

---

### 👍 Advantages

* Maintains **referential integrity** (no invalid data) ([GeeksforGeeks][3])
* Connects multiple tables
* Avoids redundancy

### 👎 Disadvantages

* Slower operations (due to constraints)
* Dependency between tables
* Insert/delete restrictions

---

### 🧠 When to Use

* When you need to **connect tables**
* Example:

  * Orders → Customer_ID
  * Employee → Department_ID

---

## 🟡 4. UNIQUE KEY

### ✅ Definition

A **Unique Key** ensures all values in a column are **unique**, but it **can contain NULL (one allowed)**. ([GeeksforGeeks][4])

---

### 📌 Example

Table: USERS

| ID (PK) | Email (Unique)                    |
| ------- | --------------------------------- |
| 1       | [a@gmail.com](mailto:a@gmail.com) |
| 2       | [b@gmail.com](mailto:b@gmail.com) |
| 3       | NULL                              |

👉 Email is unique but one NULL is allowed

---

### 👍 Advantages

* Prevents duplicate values
* Can have multiple unique keys in a table ([GeeksforGeeks][4])
* Improves search performance (indexing)

### 👎 Disadvantages

* Allows NULL (may not always be desired)
* Not main identifier like primary key

---

### 🧠 When to Use

* When data must be unique but **not primary**
* Example:

  * Email
  * Phone number
  * Username

---


# 🔧 What is `ADD CONSTRAINT`?

👉 In SQL, a **constraint** is a rule applied to a table (like Primary Key, Foreign Key, Unique, etc.)

So:

> `ADD CONSTRAINT` = giving a **name to that rule**

---

## 📌 Without CONSTRAINT (simple way)

```sql
ALTER TABLE Users
ADD UNIQUE (Email);
```

👉 Works fine
❌ But **no name is given** to this unique rule

---

## 📌 With CONSTRAINT (recommended way)

```sql
ALTER TABLE Users
ADD CONSTRAINT unique_email UNIQUE (Email);
```

👉 Now:

* `unique_email` = name of the constraint

---

# 🤔 Why is it needed?

### 🔥 Main Reason: Easy deletion & management

---

## ❌ Problem WITHOUT constraint name

If you do:

```sql
ALTER TABLE Users
ADD UNIQUE (Email);
```

👉 Database gives an **auto-generated name** like:

```
UQ_23984723
```

👉 Now to delete it, you must know that random name 😬

---

## ✅ With constraint name (easy)

```sql
ALTER TABLE Users
ADD CONSTRAINT unique_email UNIQUE (Email);
```

👉 Now deletion is simple:

```sql
ALTER TABLE Users
DROP CONSTRAINT unique_email;
```

✔ Clean
✔ Easy
✔ Readable

---

# 🧠 Simple Analogy

* Without name → “Hey remove that rule…” ❌ confusing
* With name → “Remove `unique_email`” ✔ clear

---

# ⚠️ Important Note

Different DBMS use slightly different syntax:

* MySQL:

  ```sql
  DROP INDEX unique_email;
  ```

* SQL Server / PostgreSQL:

  ```sql
  DROP CONSTRAINT unique_email;
  ```

👉 In exams → **use `DROP CONSTRAINT` (standard)**

---

# 🧾 BASIC SYNTAX (VERY IMPORTANT FOR YOU)

---

# 🟢 1. PRIMARY KEY

## Create table

```sql
CREATE TABLE table_name (
    column_name datatype,
    CONSTRAINT pk_name PRIMARY KEY (column_name)
);
```

## Add

```sql
ALTER TABLE table_name
ADD CONSTRAINT pk_name PRIMARY KEY (column_name);
```

## Drop

```sql
ALTER TABLE table_name
DROP CONSTRAINT pk_name;
```

---

# 🔵 2. FOREIGN KEY

## Create table

```sql
CREATE TABLE table_name (
    column_name datatype,
    CONSTRAINT fk_name FOREIGN KEY (column_name)
    REFERENCES parent_table(parent_column)
);
```

## Add

```sql
ALTER TABLE table_name
ADD CONSTRAINT fk_name FOREIGN KEY (column_name)
REFERENCES parent_table(parent_column);
```

## Drop

```sql
ALTER TABLE table_name
DROP CONSTRAINT fk_name;
```

---

# 🟡 3. UNIQUE KEY

## Create table

```sql
CREATE TABLE table_name (
    column_name datatype,
    CONSTRAINT unique_name UNIQUE (column_name)
);
```

## Add

```sql
ALTER TABLE table_name
ADD CONSTRAINT unique_name UNIQUE (column_name);
```

## Drop

```sql
ALTER TABLE table_name
DROP CONSTRAINT unique_name;
```