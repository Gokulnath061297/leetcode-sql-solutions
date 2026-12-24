-- Problem: 584. Find Customer Referee
-- Link: https://leetcode.com/problems/find-customer-referee/
-- Difficulty: Easy
-- Approach: Return customers NOT referred by id 2.
-- Key insight: referee_id != 2 alone misses rows where referee_id is NULL,
-- because any comparison with NULL returns UNKNOWN (not TRUE),
-- so those rows get filtered out. Handle NULL explicitly.

SELECT
    name
FROM Customer
WHERE referee_id != 2
   OR referee_id IS NULL;
