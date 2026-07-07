-- source: stg_gin_unearned_transactions  pk: utrans_code
SELECT
  utrans_code,
  utrans_year,
  utrans_month,
  utrans_prepared_by,
  utrans_prepared_date,
  utrans_authorized_date,
  utrans_authorized_by,
  utrans_authorized,
  utrans_itb_code,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY utrans_code ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_gin_unearned_transactions') }}
ORDER BY utrans_code, valid_from
