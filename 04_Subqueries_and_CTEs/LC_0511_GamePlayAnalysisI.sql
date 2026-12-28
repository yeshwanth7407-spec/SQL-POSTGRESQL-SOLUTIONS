/*
============================================================
Problem Name : Game Play Analysis I
Platform     : LeetCode
LeetCode ID  : 511
Difficulty   : Easy
Topic        : Subqueries and CTEs
Date Solved  : 2026-12-28

Problem Statement:
Given a table Activity(player_id, device_id, event_date, games_played)
where (player_id, event_date) is the primary key, write a solution to
find the first login date for each player. Return the result in any order.

Approach:
Correlated Subquery with MIN():
- For each row `ac` in `Activity`, run a subquery to find the earliest
  `event_date` matching `ac.player_id`.
- Keep only the row where `ac.event_date` equals that minimum date.
- Since (player_id, event_date) is the primary key, each player is
  guaranteed to have at most one matching row.

Time Complexity  : O(N^2) worst-case if executed as a nested-loop lookup
                   without an index on (player_id, event_date).
Space Complexity : O(1) auxiliary space.
============================================================
*/

SELECT player_id, event_date AS first_login
FROM Activity ac
WHERE event_date = (
    SELECT MIN(event_date)
    FROM Activity
    WHERE ac.player_id = player_id
);