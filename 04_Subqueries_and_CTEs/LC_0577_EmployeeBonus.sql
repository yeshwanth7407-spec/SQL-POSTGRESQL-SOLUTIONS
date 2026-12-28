/*
============================================================
Problem Name : Employee Bonus
Platform     : LeetCode
LeetCode ID  : 577
Difficulty   : Easy
Topic        : Joins
Date Solved  : 2026-12-29

Problem Statement:
Given tables Employee(empId, name, supervisor, salary) and
Bonus(empId, bonus), report the name and bonus amount of each
employee with a bonus less than 1000 (including employees who
have no bonus record). Return the result in any order.

Approach:
LEFT JOIN with NULL-Safe Filtering:
- Perform a `LEFT JOIN` from `Employee e` to `Bonus b` on `e.empId = b.empId`
  so every employee is retained even if they have no matching row in `Bonus`.
- Filter the joined rows with `WHERE b.bonus < 1000 OR b.bonus IS NULL`
  because in SQL, `NULL < 1000` evaluates to unknown rather than true.

Time Complexity  : O(N + M) with a hash join (where N = Employee rows, M = Bonus rows).
Space Complexity : O(M) auxiliary space for the hash table (if hash join is chosen).
============================================================
*/

SELECT e.name, b.bonus
FROM Employee e
LEFT JOIN Bonus b
  ON e.empId = b.empId
WHERE b.bonus < 1000
   OR b.bonus IS NULL;