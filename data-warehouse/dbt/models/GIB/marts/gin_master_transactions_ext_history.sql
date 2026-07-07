-- source: stg_gin_master_transactions_ext  pk: mtran_col_code
SELECT
  mtran_col_code,
  mtran_col_ref_no,
  mtran_col_mtran_no,
  mtran_col_desc,
  mtran_col_value,
  mtran_col_status,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY mtran_col_code ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_gin_master_transactions_ext') }}
ORDER BY mtran_col_code, valid_from
