-- source: stg_gin_xol_treaty_arrangements  pk: xta_code
SELECT
  xta_code,
  xta_sht_desc,
  xta_desc,
  xta_type,
  xta_vlmp,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY xta_code ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_gin_xol_treaty_arrangements') }}
ORDER BY xta_code, valid_from
