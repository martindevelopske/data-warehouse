-- source: stg_load_dates  pk: poll_code
SELECT
  poll_code,
  poll_old_policy_no,
  poll_cover_from,
  poll_cover_to,
  poll_renewal_date,
  poll_new_policy_no,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY poll_code ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_load_dates') }}
ORDER BY poll_code, valid_from
