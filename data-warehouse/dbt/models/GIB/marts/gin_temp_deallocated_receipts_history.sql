-- source: stg_gin_temp_deallocated_receipts  pk: tdr_code
SELECT
  tdr_code,
  tdr_cr_mtran_no,
  tdr_dr_mtran_no,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY tdr_code ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_gin_temp_deallocated_receipts') }}
ORDER BY tdr_code, valid_from
