-- source: stg_gin_pending_reasons_types  pk: rst_code
SELECT
  rst_code,
  rst_sht_desc,
  rst_desc,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY rst_code ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_gin_pending_reasons_types') }}
ORDER BY rst_code, valid_from
