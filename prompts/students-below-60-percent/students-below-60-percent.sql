-- Returns students whose overall course score is less than 60%
-- Uses Canvas Data 2 DAP schema

SELECT
  u.id AS user_id,
  u.name AS student_name,
  c.id AS course_id,
  c.name AS course_name,
  s.current_score AS percent_score
FROM
  canvas.scores s
JOIN
  canvas.enrollments e ON s.enrollment_id = e.id
JOIN
  canvas.users u ON e.user_id = u.id
JOIN
  canvas.courses c ON e.course_id = c.id
WHERE
  s.course_score = TRUE
  AND s.current_score < 60
  AND e.type = 'StudentEnrollment'
  AND e.workflow_state = 'active'
ORDER BY
  percent_score ASC;