-- source: stg_gin_class_treaties  pk: clt_code
SELECT
  clt_code,
  clt_ta_code,
  clt_ta_sht_desc,
  clt_scl_code,
  clt_wef,
  clt_wet,
  clt_as_code,
  clt_retention_limit,
  clt_min_eml,
  clt_fac_oblig_limit,
  clt_insured_limit,
  clt_claim_limit,
  ctl_fi_cede_rate,
  clt_ri_prem_tax_rate,
  clt_ri_prem_tax_div_fact,
  clt_ri_prem_tax_recvry_pct,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY clt_code ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_gin_class_treaties') }}
ORDER BY clt_code, valid_from
