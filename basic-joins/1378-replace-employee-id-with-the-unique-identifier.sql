-- Problem: 1378. Replace Employee ID With The Unique Identifier
-- Link: https://leetcode.com/problems/replace-employee-id-with-the-unique-identifier/
-- Difficulty: Easy
-- Approach: Show every employee with their unique_id, or NULL if they have none.
-- Key insight: use LEFT JOIN, not INNER JOIN. An INNER JOIN would drop employees
-- who have no row in EmployeeUNI; LEFT JOIN keeps all rows from Employees
-- and fills unique_id with NULL where there is no match.

SELECT
    eu.unique_id,
    e.name
FROM Employees AS e
LEFT JOIN EmployeeUNI AS eu
    ON e.id = eu.id;
