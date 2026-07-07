-- source: stg_hte_gin_perm_disability_scales  pk: rn_
SELECT
  rn_,
  pds_code,
  pds_organization_code,
  glt_version,
  pds_injury_pct,
  pds_injury_desc,
  pds_sht_desc,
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
FROM {{ ref('stg_hte_gin_perm_disability_scales') }}
ORDER BY rn_, valid_from
