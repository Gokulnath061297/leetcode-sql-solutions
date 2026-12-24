-- Problem: 595. Big Countries
-- Link: https://leetcode.com/problems/big-countries/
-- Difficulty: Easy
-- Approach: A country is "big" if EITHER condition is true, so use OR.

SELECT
    name,
    population,
    area
FROM World
WHERE area >= 3000000
   OR population >= 25000000;
