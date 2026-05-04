What is a Transaction?
A transaction is a group of SQL operations that execute as a single unit.
Either:
    All succeed → changes saved
    Any fail → everything rolled back


Example:

    START TRANSACTION;

    UPDATE accounts SET balance = balance - 100 WHERE id = 1;
    UPDATE accounts SET balance = balance + 100 WHERE id = 2;

    COMMIT;

ACID Properties (VERY IMPORTANT – interview favorite)
1. Atomicity (All or Nothing)
    If one query fails → entire transaction fails
2. Consistency
    DB moves from one valid state → another valid state
3. Isolation
    Transactions don’t interfere with each other
4. Durability
    Once committed → data is permanently saved (even after crash)

Transaction Control Commands (TCL)
1. START TRANSACTION
    START TRANSACTION;
2. COMMIT
    COMMIT;
    ✔ Saves all changes
3. ROLLBACK
    ROLLBACK;
    ❌ Undo all changes
4. SAVEPOINT
    SAVEPOINT sp1;
5. ROLLBACK TO SAVEPOINT
    ROLLBACK TO sp1;

Common Problems (VERY IMPORTANT)
1. Dirty Read
    Reading uncommitted data
2. Non-repeatable Read
    Same query → different result in same transaction
3. Phantom Read
    New rows appear during transaction


Why NOT always use transactions?
-overusing transactions can hurt performance and scalability.

1. Locks → Reduced Concurrency
    When you start a transaction and modify data:
        START TRANSACTION;
        UPDATE products SET stock = stock - 1 WHERE id = 10;
    -MySQL locks that row
    Now:
        Other users must wait
        System becomes slow under load
    -More transactions = more locks = more waiting

2. Long Transactions = Big Problem
If a transaction runs too long:
    Locks are held for a long time 
    Other queries get blocked 
    Can cause deadlocks

3. Memory & Undo Log Overhead
    MySQL (InnoDB) keeps:
        Undo logs (for rollback)
        Version history (for isolation / MVCC)
    More transactions = more memory + disk usage

4. Not Needed for Simple Queries
    This is the biggest mistake.
    UPDATE users SET name = 'uname' WHERE id = 1;
    - With autocommit ON:
        Already safe 
        Already atomic 
    - Wrapping this in transaction = useless overhead
  
5. Throughput Decreases
    High traffic systems:
        Many small transactions = OK
        Few long transactions = BAD
    Transactions reduce parallel execution

-Use transactions only when consistency across multiple queries matters


Transaction anomalies:
Anomalies happen because multiple transactions access the same data at the same time with insufficient isolation.
Main Cause → Concurrent Access
    Multiple transactions
    Same data
    Same time

- This creates conflicts
1. Dirty Read

![Dirty Read](image-4.png)

What is it?
Reading uncommitted data from another transaction.
Example
    Transaction A
        START TRANSACTION;
        UPDATE accounts SET balance = 500 WHERE id = 1;
        -- not committed yet
    Transaction B
        SELECT balance FROM accounts WHERE id = 1; -- sees 500 
    Then Transaction A ROLLBACK;
    -now Transaction B value 500 that never actually existed!
-Problem
    Wrong data read
    Can break business logic
How to Prevent
    Use isolation level:
        SET TRANSACTION ISOLATION LEVEL READ COMMITTED;
    Or higher:
        REPEATABLE READ
        SERIALIZABLE
    -Why it works
        MVCC ensures you only see committed versions


2. Non-Repeatable Read

![Non-Repeatable Read](image-5.png)

Definition
Same query → different result in same transaction
Example 
    Transaction A
        START TRANSACTION;
        SELECT balance FROM accounts WHERE id = 1;  -- 100
    Transaction B
        UPDATE accounts SET balance = 200 WHERE id = 1;
        COMMIT;
    Back to A
        SELECT balance FROM accounts WHERE id = 1;  -- 200 ❌
Problem
        A expected consistency
        But data changed mid-transaction
How to Prevent
    Use:
        SET TRANSACTION ISOLATION LEVEL REPEATABLE READ;
    MySQL default use this isolation level
    -Why it works
        MVCC gives consistent snapshot(last commit snapshot)
        Same query → same result

3. Phantom Read

![Phantom Read](image-6.png)

![Phantom Read](image-7.png)
Definition
    New rows appear (or disappear) in same transaction
Example
    Transaction A
        START TRANSACTION;
        SELECT * FROM orders WHERE amount > 100;  -- returns 2 rows
    Transaction B
        INSERT INTO orders VALUES (3, 150);
        COMMIT;
    Back to A
        SELECT * FROM orders WHERE amount > 100;  -- now 3 rows ❌
Problem
    Rows “magically appear”
    Breaks consistency in reports/logic
How to Prevent
    use : SET TRANSACTION ISOLATION LEVEL SERIALIZABLE;
    Use REPEATABLE READ (default)
    MySQL uses gap locks / next-key locks

4. Lost Update

![Lost Update](image-8.png)

Definition
    One transaction overwrites another’s update
Example Timeline
    Initial value = 100
    Transaction A
        START TRANSACTION;
        SELECT balance FROM accounts WHERE id = 1;  -- 100
    Transaction B
        START TRANSACTION;
        SELECT balance FROM accounts WHERE id = 1;  -- 100
        UPDATE accounts SET balance = 150 WHERE id = 1;
        COMMIT;
    Back to A
        UPDATE accounts SET balance = 120 WHERE id = 1;
        COMMIT;
    Final value = 120 ❌ (B’s update lost)
How to Prevent
    Method 1: Use FOR UPDATE
        SELECT balance FROM accounts WHERE id = 1 FOR UPDATE;
        UPDATE accounts SET balance = balance - 100 WHERE id = 1;
        -Locks row → no overwrite


locks in transaction

Normal SELECT - No locks
    Uses MVCC (snapshot read)
    Reads old committed version
UPDATE - Exclusive Lock (X lock) on row
    Locks that row
    Blocks other writes
    Prevents lost update
DELETE - Exclusive Lock (X lock)
INSERT - Insert intention lock / Auto-inc lock


MVCC (Multi-Version Concurrency Control) means:
    Instead of locking rows for reads, MySQL keeps multiple versions of data
    How it works (intuition)
        Every row has hidden info:
        transaction id
        old versions (undo log)
    When you read:
        You see a snapshot of data
        Not necessarily the latest

What is Locking?
    “Block others so I can safely read/write this data”

Types of Locks in MySQL (InnoDB)
1. Shared Lock (S Lock) – Read Lock
    -Used when reading data
        SELECT * FROM users WHERE id = 1 LOCK IN SHARE MODE;
    Behavior:
        - Multiple reads allowed
        - Blocks writes

2. Exclusive Lock (X Lock) – Write Lock
    -Used when modifying data
        UPDATE users SET name = 'A' WHERE id = 1;
    Behavior:
        -No other read/write allowed
        -Full control over row
3. Row-Level Lock (Most Important)
    -Locks only specific rows
        UPDATE users SET name = 'A' WHERE id = 1;
    ✔ Efficient
    ✔ High concurrency
4. Table-Level Lock
    -Locks entire table
        LOCK TABLE users WRITE;
    -Blocks everything
    -Low performance
5. Intent Locks
    -Used internally by MySQL
    Types:
        -IS (Intent Shared)
        -IX (Intent Exclusive)
    Purpose: “I’m going to lock some rows in this table”
6. Gap Lock
    -Locks a range between rows, not actual rows
        SELECT * FROM users WHERE id BETWEEN 10 AND 20 FOR UPDATE;
    -MySQL locks:
        Rows with id 10–20
        AND the gap between them



What are Isolation Levels?
-Isolation levels define:
“How much one transaction can see the changes of another transaction”

Higher isolation =
    -More consistency
    -More locking / slower

The 4 Isolation Levels
    READ UNCOMMITTED
    READ COMMITTED
    REPEATABLE READ (MySQL default)
    SERIALIZABLE

1. READ UNCOMMITTED (Lowest ❌)
    -Behavior
        Can read uncommitted data
    -Example
        T1: UPDATE users SET balance = 500 WHERE id = 1; -- not committed
        T2: SELECT balance FROM users WHERE id = 1; -- sees 500 ❌
    -Problems
        Dirty read ❌
        Non-repeatable ❌
        Phantom ❌
2. READ COMMITTED
    -Behavior
        Only sees committed data
    -Example
        T1: UPDATE balance = 500 (not committed)
        T2: SELECT → sees OLD value ✅
    -Prevents
        Dirty read ✅
    -Allows
        Non-repeatable read
        Phantom read
    InnoDB Implementation
        -Uses MVCC with fresh snapshot per query
        -Each SELECT gets latest committed version
        -Snapshot changes every committed write query
    Key Point
        Same query → may return different result
3. REPEATABLE READ (Default )
    -Behavior
        Same query → same result inside transaction
    -Example
        T1: SELECT balance → 100
        T2: UPDATE balance → 200 COMMIT
        T1: SELECT again → still 100 ✅
    -Prevents
        Dirty read ✅
        Non-repeatable read ✅
    -Phantom read?
        - In theory: YES
        - In MySQL: NO (due to gap locks)
    -InnoDB Implementation (VERY IMPORTANT)
        Combines:
        1. MVCC (Snapshot Read)
                First SELECT creates snapshot
                All future reads use same snapshot
        2. Next-Key Locks (for writes)
                Range queries use:
                Row lock + Gap lock
        - Prevents inserts in range → no phantom
        - Key Insight
            MVCC handles reads
            Locks handle writes
4. SERIALIZABLE (Highest 🔒)
   - Behavior
        Transactions behave like running one by one
   - Example
        SELECT * FROM orders WHERE amount > 100;
   - Internally becomes:
        SELECT * FROM orders WHERE amount > 100 FOR UPDATE;
   ✔ Prevents ALL
        Dirty read ✅
        Non-repeatable read ✅
        Phantom read ✅
    - InnoDB Implementation
            Converts reads into locking reads
        - Applies:
            Shared locks
            Range locks
    - Heavy blocking 😬
    - Downside
        Very slow
        Low concurrency
    
| Level            | Dirty Read | Non-Repeatable | Phantom             | Mechanism           |
| ---------------- | ---------- | -------------- | ------------------- | ------------------- |
| READ UNCOMMITTED | ❌          | ❌            | ❌                  | Almost no isolation |
| READ COMMITTED   | ✅          | ❌            | ❌                  | MVCC (per query)    |
| REPEATABLE READ  | ✅          | ✅            | ⚠️ (fixed in MySQL) | MVCC + gap locks    |
| SERIALIZABLE     | ✅          | ✅            | ✅                  | Full locking        |


What is a Deadlock ?
    A deadlock happens when two transactions wait on each other forever:

T1 locks Row A → wants Row B
T2 locks Row B → wants Row A
➡️ Both wait → deadlock

Deadlock Prevention (Core Idea)
    Deadlock prevention works by breaking one of the 4 necessary conditions of deadlock (from Operating Systems)

4 conditions required for deadlock:
    Mutual exclusion
    Hold and wait
    No preemption
    Circular wait
-Prevention = eliminate at least one of these

Main Deadlock Prevention Techniques
1.  Eliminate Circular Wait (MOST IMPORTANT)
Idea:
    Force transactions to acquire locks in a fixed order

    Example:
        Always lock in order:
        Table A → Table B → Table C
        Why it works:
        No circular dependency can form.
    Example:
        T1: locks A → then B
        T2: must also lock A before B
        ➡️ No deadlock possible

2.  Eliminate Hold and Wait
Idea:

Transaction must request all required locks at once

Example:

Instead of:

lock A → then later lock B

Do:

lock A + B together
Problem:
Hard to know all locks in advance
Reduces concurrency
3. 🔄 Allow Preemption (Take Locks Away)
Idea:

If a transaction can’t get a lock → force it to release its locks

Example:
T1 holds A, wants B
T2 holds B
➡️ Abort T1 → release A → retry later
Used in DB:

This is similar to rollback behavior in InnoDB

4. ⏳ Timestamp-Based Prevention (Very Important)

Used in databases like MySQL internally.

Each transaction gets a timestamp.
Two famous algorithms:
🔹 Wait-Die Scheme
Older transaction → can wait
Younger transaction → gets aborted (dies)
Example:
T1 (older) wants lock from T2 → wait
T2 (younger) wants lock from T1 → ❌ abort
🔹 Wound-Wait Scheme
Older transaction → forces younger to abort
Younger transaction → waits
Example:
T1 (older) wants lock from T2 → abort T2
T2 (younger) wants lock from T1 → wait