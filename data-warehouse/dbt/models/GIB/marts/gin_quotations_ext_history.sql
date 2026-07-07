-- source: stg_gin_quotations_ext  pk: quot_col_code
SELECT
  quot_col_code,
  quot_col_quot_code,
  quot_col_quot_no,
  quot_col_desc,
  quot_col_value,
  quot_col_status,
  quot_multiprod_no,
  quot_multiprod_no_desc,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY quot_col_code ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_gin_quotations_ext') }}
ORDER BY quot_col_code, valid_from
