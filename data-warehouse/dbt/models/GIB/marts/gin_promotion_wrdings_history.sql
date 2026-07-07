-- source: stg_gin_promotion_wrdings  pk: prmd_code
SELECT
  prmd_code,
  prmd_narration,
  prmd_wef,
  prmd_wet,
  prmd_pro_code,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY prmd_code ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_gin_promotion_wrdings') }}
ORDER BY prmd_code, valid_from
