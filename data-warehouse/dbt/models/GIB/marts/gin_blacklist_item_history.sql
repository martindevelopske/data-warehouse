-- source: stg_gin_blacklist_item  pk: bi_code
SELECT
  bi_code,
  bi_blt_code,
  bi_desc,
  blt_reason,
  blt_wef,
  blt_wet,
  blt_created_by,
  blt_created_date,
  blt_updated_by,
  blt_updated_date,
  bi_version,
  bi_organization_code,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY bi_code ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_gin_blacklist_item') }}
ORDER BY bi_code, valid_from
