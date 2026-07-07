-- source: stg_gin_classes  pk: cla_code
SELECT
  cla_code,
  cla_descn,
  cla_wef,
  cla_wet,
  cla_crg_code,
  cla_claim_crg_code,
  cla_rein_crg_code,
  cla_sht_desc,
  cla_max_pol_accum_limit,
  cla_max_insured_accum_limit,
  param_org_code,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY cla_code ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_gin_classes') }}
ORDER BY cla_code, valid_from
