/*
============================================================
Problem Name : Rising Temperature
Platform     : LeetCode
LeetCode ID  : 197
Difficulty   : Easy
Topic        : Subqueries and CTEs
Date Solved  : 2026-12-28

Problem Statement:
Given a table Weather(id, recordDate, temperature) where id is unique
and no two rows share the same recordDate, find all dates' ids with
higher temperatures compared to their previous calendar date (yesterday).

Approach:
Correlated Subquery with Date Arithmetic:
- For each row `f` in `Weather`, run a subquery to fetch the temperature
  for the exact previous calendar date (`f.recordDate - INTERVAL '1 day'`).
- Compare `f.temperature` against that subquery's returned value.
- If yesterday's date is missing, the subquery returns `NULL`, and the
  comparison evaluates to unknown (filtered out), safely handling gaps in dates.

Time Complexity  : O(N^2) worst-case without an index on recordDate;
                   O(N log N) with a B-tree index on recordDate.
Space Complexity : O(1) auxiliary space.
============================================================
*/

SELECT id
FROM Weather f
WHERE temperature > (
    SELECT temperature
    FROM Weather
    WHERE recordDate = f.recordDate - INTERVAL '1 day'
);