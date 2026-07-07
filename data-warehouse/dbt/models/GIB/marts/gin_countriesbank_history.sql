-- source: stg_gin_countriesbank  pk: cou_code
SELECT
  cou_code,
  cou_name,
  cou_base_curr,
  cou_sht_desc,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY cou_code ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_gin_countriesbank') }}
ORDER BY cou_code, valid_from
