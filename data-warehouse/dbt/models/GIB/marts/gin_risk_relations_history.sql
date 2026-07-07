-- source: stg_gin_risk_relations  pk: relr_code
SELECT
  relr_code,
  relr_sht_desc,
  relr_desc,
  relr_ta_code,
  relr_ta_sht_desc,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY relr_code ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_gin_risk_relations') }}
ORDER BY relr_code, valid_from
