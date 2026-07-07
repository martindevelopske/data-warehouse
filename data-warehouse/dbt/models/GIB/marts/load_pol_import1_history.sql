-- source: stg_load_pol_import1  pk: pcnt
SELECT
  pcnt,
  policyno,
  account,
  class,
  clientno,
  inceptdt,
  uwcalc,
  brnch,
  agent,
  renewal,
  wef,
  wet,
  type,
  sum,
  gross,
  a_pol_agnt_agent_code,
  a_agnt_sht_desc,
  a_pol_brn_code,
  a_pol_brn_sht_desc,
  a_pol_pro_code,
  a_pol_prp,
  a_pro_sht_desc,
  a_scl_code,
  newclass,
  forload,
  a_prp_sht_desc,
  new_polno,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY pcnt ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_load_pol_import1') }}
ORDER BY pcnt, valid_from
