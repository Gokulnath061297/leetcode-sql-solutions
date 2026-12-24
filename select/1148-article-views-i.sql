-- Problem: 1148. Article Views I
-- Link: https://leetcode.com/problems/article-views-i/
-- Difficulty: Easy
-- Approach: An author viewed their own article when author_id = viewer_id.
-- Key insight: the same author can view their own articles many times,
-- so use DISTINCT to avoid duplicate ids. Rename the column to "id"
-- and sort ascending as required.

SELECT DISTINCT
    author_id AS id
FROM Views
WHERE author_id = viewer_id
ORDER BY id;
