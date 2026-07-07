-- source: stg_tqc_subdivisions  pk: sdiv_code
SELECT
  sdiv_code,
  sdiv_name,
  sdiv_sht_desc,
  sdiv_div_code,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY sdiv_code ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_tqc_subdivisions') }}
ORDER BY sdiv_code, valid_from
