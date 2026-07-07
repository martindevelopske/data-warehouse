-- source: stg_hte_gin_pend_rsn  pk: rn_
SELECT
  rn_,
  prs_code,
  prs_organization_code,
  prs_version,
  glt_version,
  prs_desc,
  prs_lvl,
  prs_rst_sht_desc,
  prs_sht_desc,
  prs_type,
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
FROM {{ ref('stg_hte_gin_pend_rsn') }}
ORDER BY rn_, valid_from
