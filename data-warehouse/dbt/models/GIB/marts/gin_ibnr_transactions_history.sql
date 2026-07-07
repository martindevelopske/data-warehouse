-- source: stg_gin_ibnr_transactions  pk: uirans_code
SELECT
  uirans_code,
  uirans_year,
  uirans_month,
  uirans_prepared_by,
  uirans_prepared_date,
  uirans_authorized_date,
  uirans_authorized_by,
  uirans_authorized,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY uirans_code ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_gin_ibnr_transactions') }}
ORDER BY uirans_code, valid_from
