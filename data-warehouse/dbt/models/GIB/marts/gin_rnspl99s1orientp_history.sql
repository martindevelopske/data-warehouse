-- source: stg_gin_rnspl99s1orientp  pk: pol_policy_no_
SELECT
  pol_policy_no_,
  pol_client_sht_dsc,
  pol_details,
  pol_agn_sht_desc,
  pol_from,
  pol_to,
  pol_renewal,
  pol_stamp,
  pol_sum_insured,
  pol_premiu,
  pol_clnt_name,
  pol_status,
  agent_code,
  load,
  load_remarks,
  brn_code,
  pol_brn_sht_desc,
  pro_sht_desc,
  a_pol_prp_code,
  pol_inception_dt,
  pol_inception_uwyr,
  poltype,
  pol_commission_allowed,
  pol_coinsurance,
  pol_cur_code,
  pol_cur_symbol,
  pol_trans_eff_wet,
  new_pol_no,
  new_agn_code,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY pol_policy_no_ ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_gin_rnspl99s1orientp') }}
ORDER BY pol_policy_no_, valid_from
