-- source: stg_hte_gin_blacklist_item  pk: rn_
SELECT
  rn_,
  bi_blt_code,
  bi_code,
  bi_organization_code,
  blt_wef,
  blt_wet,
  bi_version,
  bi_desc,
  blt_reason,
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
FROM {{ ref('stg_hte_gin_blacklist_item') }}
ORDER BY rn_, valid_from
