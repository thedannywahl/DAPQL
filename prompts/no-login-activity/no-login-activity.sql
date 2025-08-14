SELECT DISTINCT
  SPLIT(u.name, ' ') [OFFSET(0)] AS 'First Name',
  SPLIT(u.name, ' ') [OFFSET(ARRAY_LENGTH(SPLIT(u.name, ' ')) - 1)] AS 'Last Name'
FROM
  'users' AS u
  JOIN 'enrollments' AS e ON u.id = e.user_id
WHERE
  _e.workflow_state = 'active'
  AND e.type = 'StudentEnrollment'
  AND u.workflow_state NOT IN ('deleted', '__dap_unspecified__')