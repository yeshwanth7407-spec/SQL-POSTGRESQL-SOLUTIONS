/*
============================================================
Problem Name : Find Customer Referee
Platform     : LeetCode
LeetCode ID  : 584
Difficulty   : Easy
Topic        : Select and Filtering
Date Solved  : 2026-12-29

Problem Statement:
Given a table Customer(id, name, referee_id), find the names of the
customers that are not referred by the customer with id = 2 (including
customers with no referee). Return the result in any order.

Approach:
NULL-Safe Inequality Filtering:
- Use `referee_id <> 2` to exclude customers referred by customer 2.
- Explicitly add `OR referee_id IS NULL` because SQL uses three-valued
  logic (`UNKNOWN`, `TRUE`, `FALSE`), so `NULL <> 2` evaluates to
  `UNKNOWN` and would otherwise drop rows with a NULL `referee_id`.

Time Complexity  : O(N) full table scan (or index scan if indexed on referee_id).
Space Complexity : O(1) auxiliary space.
============================================================
*/

SELECT name
FROM Customer
WHERE referee_id <> 2
   OR referee_id IS NULL;  
  
  -- we also might have used "WHERE referee_id IS DISTINCT FROM 2"