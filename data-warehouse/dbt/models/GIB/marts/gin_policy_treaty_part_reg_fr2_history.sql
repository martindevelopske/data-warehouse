-- source: stg_gin_policy_treaty_part_reg_fr2  pk: trtpg_code
SELECT
  trtpg_code,
  trtpg_ptotr_code,
  trtpg_part_code,
  trtpg_pr_code,
  trtpg_rskrg_code,
  trtpg_trtrg_code,
  trtpg_rei_code,
  trtpg_cede_rate,
  trtpg_si_amt_pcur,
  trtpg_si_amt_tcur,
  trtpg_comm_amt_pcur,
  trtpg_comm_amt_tcur,
  trtpg_prem_amt_pcur,
  trtpg_prem_amt_tcur,
  trtpg_trt_code,
  trtpg_trt_sht_desc,
  trtpg_agnt_agent_code,
  trtpg_agnt_sht_desc,
  trtpg_uwyr,
  trtpg_pol_batch_no,
  trtpg_pol_policy_no,
  trtpg_pol_ren_endos_no,
  trtpg_ipu_code,
  trtpg_rprem_tax_pcur,
  trtpg_rprem_tax_tcur,
  trtpg_prem_tax_pcur,
  trtpg_prem_tax_tcur,
  trtpg_ta_code,
  trtpg_as_code,
  trtpg_fiscal_year,
  trtpg_trs_code,
  trtpg_trs_sht_desc,
  trtpg_trpa_code,
  trtpg_mgt_fee_tcur,
  trtpg_mgt_fee_pcur,
  trtpg_refund_rprem_tax,
  trtpg_refund_prem_tax,
  trtpg_refund_mgt_fee,
  trtpg_co_rprem_tax_pcur,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY trtpg_code ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_gin_policy_treaty_part_reg_fr2') }}
ORDER BY trtpg_code, valid_from
