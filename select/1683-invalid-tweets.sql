-- Problem: 1683. Invalid Tweets
-- Link: https://leetcode.com/problems/invalid-tweets/
-- Difficulty: Easy
-- Approach: A tweet is invalid when its content has more than 15 characters.
-- Key insight: use CHAR_LENGTH (counts characters), not LENGTH, which in
-- MySQL counts bytes and can over-count emojis or non-English text.

SELECT
    tweet_id
FROM Tweets
WHERE CHAR_LENGTH(content) > 15;
