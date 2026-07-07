-- source: stg_deleted_pa_receipts  pk: mtran_no
SELECT
  mtran_no,
  mtran_ref_no,
  mtran_rct_code,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY mtran_no ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_deleted_pa_receipts') }}
ORDER BY mtran_no, valid_from
