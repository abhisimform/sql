### 1. **Show Tables:**

```sql
SHOW TABLES;
```

```sql
SHOW FULL TABLES;
```

### 2. **Show Database Information:**

```sql
SHOW DATABASES;
```

```sql
SHOW VARIABLES;
```

```sql
SHOW COLLATION;
```

```sql
SHOW ENGINES;
```

### 3. **Show Procedure and Function Information:**

```sql
SHOW PROCEDURE STATUS;
```

```sql
SHOW PROCEDURE STATUS WHERE Db = 'test';
```

```sql
SHOW FUNCTION STATUS;
```

```sql
SHOW CREATE PROCEDURE procedure_name;
```

```sql
SHOW CREATE FUNCTION function_name;
```

### 4. **Show Trigger Information:**

```sql
SHOW TRIGGERS;
```

```sql
SHOW TRIGGERS FROM test;
```

```sql
SHOW CREATE TRIGGER trigger_name;
```

### 5. **Show Index Information:**

```sql
SHOW INDEX FROM table_name;
```

```sql
SHOW KEYS FROM table_name;
```

### 6. **Show Column Information:**

```sql
SHOW COLUMNS FROM table_name;
```

```sql
SHOW FIELDS FROM table_name;
```

### 7. **Show Server Status and Variables:**

```sql
SHOW STATUS;
```

```sql
SHOW GLOBAL STATUS;
```

```sql
SHOW SESSION STATUS;
```

```sql
SHOW VARIABLES LIKE 'key_name';
```

### 8. **Show User Privileges and Grants:**

```sql
SHOW GRANTS FOR 'username'@'hostname';
```

```sql
SHOW USERS;
```

### 9. **Show Keys and Constraints:**

```sql
SHOW CREATE TABLE table_name;
```

```sql
SHOW CONSTRAINTS FROM table_name;
```

### 10. **Show Foreign Key Information:**

```sql
SHOW TABLE STATUS LIKE 'table_name';
```

```sql
SHOW CREATE TABLE table_name;
```

### 11. **Show Current Connections:**

```sql
SHOW PROCESSLIST;
```

```sql
SHOW FULL PROCESSLIST;
```

### 12. **Show Replication Information:**

```sql
SHOW MASTER STATUS;
```

```sql
SHOW SLAVE STATUS;
```

### 13. **Show Logs (for troubleshooting):**

```sql
SHOW BINARY LOGS;
```

```sql
SHOW ERRORS;
```

```sql
SHOW WARNINGS;
```

---
