-- source: stg_new_policies  pk: codeno
SELECT
  codeno,
  old_policy_no,
  new_policy_no,
  renamed,
  serialno,
  timestmp,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY codeno ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_new_policies') }}
ORDER BY codeno, valid_from
