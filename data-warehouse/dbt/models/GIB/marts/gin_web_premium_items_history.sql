-- source: stg_gin_web_premium_items  pk: gwpi_code
SELECT
  gwpi_code,
  gwpi_scl_code,
  gwpi_name,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY gwpi_code ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_gin_web_premium_items') }}
ORDER BY gwpi_code, valid_from
