-- source: stg_hte_gin_spare_parts  pk: rn_
SELECT
  rn_,
  spt_code,
  spt_lower_limit,
  spt_org_code,
  spt_upper_limit,
  spt_vmod_code,
  spt_desc,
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
FROM {{ ref('stg_hte_gin_spare_parts') }}
ORDER BY rn_, valid_from
