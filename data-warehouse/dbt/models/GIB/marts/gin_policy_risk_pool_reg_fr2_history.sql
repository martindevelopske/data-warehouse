-- source: stg_gin_policy_risk_pool_reg_fr2  pk: poorg_code
SELECT
  poorg_code,
  poorg_prprd_code,
  poorg_pr_code,
  poorg_rskrg_code,
  poorg_scrpr_code,
  poorg_rein_pool_rate,
  poorg_ipu_code,
  poorg_scl_code,
  poorg_covt_code,
  poorg_pol_batch_no,
  poorg_rein_pool_amt,
  poorg_rein_pool_comm_rate,
  poorg_rein_pool_vat_rate,
  poorg_rein_pool_comm_amt,
  poorg_rein_pool_vat_amt,
  poorg_ggt_tran_no,
  poorg_uwyr,
  poorg_pol_ren_endos_no,
  poorg_date,
  poorg_risk_trt_own_ret_amt,
  poorg_pta_code,
  poorg_os_claim_amt,
  poorg_paid_claim_amt,
  poorg_pool_net_amt,
  poorg_prrd_code,
  poorg_pool_si,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY poorg_code ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_gin_policy_risk_pool_reg_fr2') }}
ORDER BY poorg_code, valid_from
