-- source: stg_load_claims_core  pk: id
SELECT
  id,
  claim_no,
  policy_numbe,
  client_code,
  rsk,
  agency,
  year,
  loss_dte,
  adv_date,
  cau,
  cat,
  initial_reser,
  paid_to_date,
  curr_reserve,
  description1,
  description2,
  a_cmb_scl_code,
  a_cmb_pol_ren_endos_no,
  a_cmb_pol_batch_no,
  a_cmb_prp_code,
  a_own_rate,
  a_brn_code,
  a_cmb_pro_sht_desc,
  a_cmb_agnt_agent_code,
  cmb_pro_code,
  a_cmb_ipu_code,
  a_cmb_ipu_property_id,
  a_cmb_ipu_id,
  a_cmb_ipu_polin_code,
  cmb_pol_incept_date,
  cmb_pol_incept_uwyr,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY id ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_load_claims_core') }}
ORDER BY id, valid_from
