-- source: stg_hte_gin_promotion_wrdings  pk: rn_
SELECT
  rn_,
  prmd_code,
  prmd_organization_code,
  prmd_pro_code,
  prmd_wef,
  prmd_wet,
  prmd_narration,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY rn_ ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_hte_gin_promotion_wrdings') }}
ORDER BY rn_, valid_from
