-- source: stg_new_policy_no_to_rename  pk: old_policy_no
SELECT
  old_policy_no,
  current_policy_no,
  new_policy_no,
  renamed,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY old_policy_no ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_new_policy_no_to_rename') }}
ORDER BY old_policy_no, valid_from
