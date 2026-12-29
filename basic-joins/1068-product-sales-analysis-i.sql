-- Problem: 1068. Product Sales Analysis I
-- Link: https://leetcode.com/problems/product-sales-analysis-i/
-- Difficulty: Easy
-- Approach: For each sale, look up the product name from the Product table.
-- Key insight: every sale has a valid product_id, so an INNER JOIN is correct.
-- Sales is the driving table; Product just adds the name.

SELECT
    p.product_name,
    s.year,
    s.price
FROM Sales AS s
JOIN Product AS p
    ON s.product_id = p.product_id;
