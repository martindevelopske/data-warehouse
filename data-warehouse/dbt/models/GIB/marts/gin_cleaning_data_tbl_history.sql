-- source: stg_gin_cleaning_data_tbl  pk: pol_no
SELECT
  pol_no,
  claimno,
  errors,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY pol_no ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_gin_cleaning_data_tbl') }}
ORDER BY pol_no, valid_from
