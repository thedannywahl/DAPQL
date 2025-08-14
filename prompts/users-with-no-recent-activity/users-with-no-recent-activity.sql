-- List students who have not participated in any Canvas activity in the last 7 days.
SELECT
  u.id AS user_id,
  u.name AS user_name,
  u.sortable_name,
  u.created_at,
  u.updated_at
FROM
  canvas.users u
JOIN canvas.enrollments e
  ON u.id = e.user_id
  AND e.type = 'StudentEnrollment'
  AND e.workflow_state = 'active'
LEFT JOIN (
  SELECT DISTINCT user_id
  FROM canvas_logs.web_logs
  WHERE timestamp >= TIMESTAMP_SUB(CURRENT_TIMESTAMP(), INTERVAL 7 DAY)
) recent ON u.id = recent.user_id
WHERE
  recent.user_id IS NULL
  AND u.workflow_state != 'deleted'
ORDER BY u.created_at;
