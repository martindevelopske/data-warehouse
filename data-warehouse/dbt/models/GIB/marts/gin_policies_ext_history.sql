-- source: stg_gin_policies_ext  pk: pol_col_code
SELECT
  pol_col_code,
  pol_col_policy_no,
  pol_col_batch_no,
  pol_col_desc,
  pol_col_value,
  pol_col_status,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY pol_col_code ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_gin_policies_ext') }}
ORDER BY pol_col_code, valid_from
