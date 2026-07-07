-- source: stg_gin_xol_prem_error_logs  pk: trans_no
SELECT
  trans_no,
  batch_no,
  error,
  prrd_code,
  ipu_code,
  year,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY trans_no ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_gin_xol_prem_error_logs') }}
ORDER BY trans_no, valid_from
