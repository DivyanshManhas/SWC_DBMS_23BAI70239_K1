CREATE TABLE Submissions (
    sub_id INT,
    parent_id INT
);

INSERT INTO Submissions (sub_id, parent_id) VALUES 
(1, NULL),
(2, NULL),
(1, NULL),
(12, NULL),
(3, 1),
(5, 2),
(3, 1),
(4, 1),
(9, 1),
(10, 2),
(6, 7);

SELECT DISTINCT sub_id,
	CASE 
		WHEN post_comments IS NULL THEN 0
		ELSE post_comments
	END AS ps
FROM Submissions s1
LEFT JOIN
(
	SELECT parent_id, COUNT(DISTINCT Sub_id) as post_comments
	FROM Submissions
	WHERE parent_id IS NOT NULL
	GROUP BY parent_id
) s2
ON s1.sub_id = s2.parent_id
WHERE s1.parent_id IS NULL;
