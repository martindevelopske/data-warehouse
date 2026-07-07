-- source: stg_gin_claim_priority_levels  pk: cpl_code
SELECT
  cpl_code,
  cpl_sht_desc,
  cpl_level,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY cpl_code ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_gin_claim_priority_levels') }}
ORDER BY cpl_code, valid_from
