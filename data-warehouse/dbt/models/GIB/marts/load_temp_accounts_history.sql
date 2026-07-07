-- source: stg_load_temp_accounts  pk: client_no
SELECT
  client_no,
  old_no,
  acc_no,
  name,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY client_no ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_load_temp_accounts') }}
ORDER BY client_no, valid_from
