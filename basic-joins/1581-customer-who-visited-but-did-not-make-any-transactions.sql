-- Problem: 1581. Customer Who Visited but Did Not Make Any Transactions
-- Link: https://leetcode.com/problems/customer-who-visited-but-did-not-make-any-transactions/
-- Difficulty: Easy
-- Approach: Find visits with no matching transaction, then count them per customer.
-- Key insight: the "anti-join" pattern. LEFT JOIN Visits to Transactions, then keep
-- rows where the right side IS NULL: those are visits with no transaction.
-- GROUP BY customer_id and COUNT to get how many such visits each customer had.

SELECT
    v.customer_id,
    COUNT(*) AS count_no_trans
FROM Visits AS v
LEFT JOIN Transactions AS t
    ON v.visit_id = t.visit_id
WHERE t.transaction_id IS NULL
GROUP BY v.customer_id;
