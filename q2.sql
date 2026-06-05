CREATE TABLE user_actions 
( user_id INT, 
event_id INT, 
event_type VARCHAR(20), 
event_date TIMESTAMP 
); 

INSERT INTO user_actions 
VALUES 
(445, 7765, 'sign-in', '2022-06-05 12:00:00'), 
(742, 6458, 'sign-in', '2022-06-10 12:00:00'), 
(648, 3124, 'like',    '2022-06-18 12:00:00'), 
(445, 3634, 'like',    '2022-07-05 12:00:00'), 
(742, 1374, 'comment', '2022-07-15 12:00:00'), 
(999, 5555, 'sign-in', '2022-07-20 12:00:00'); 


SELECT EXTRACT(MONTH FROM MAX(post.to_extract)) AS MONTH, COUNT(*) AS ACTIVE_USER
FROM (
	SELECT user_id
	FROM user_actions
	WHERE 
		event_date >= '2022-06-01 00:00:00'
		AND
		event_date < '2022-07-01 00:00:00'
	GROUP BY user_id
) AS pre
INNER JOIN
(
	SELECT user_id, MAX(event_date) as to_extract
	FROM user_actions
	WHERE 
		event_date >= '2022-07-01 00:00:00'
		AND
		event_date < '2022-08-01 00:00:00'
	GROUP BY user_id
) AS post
ON pre.user_id = post.user_id;


SELECT EXTRACT(MONTH FROM event_date)
FROM user_actions;
