-- source: stg_gin_xol_participations  pk: xpart_code
SELECT
  xpart_code,
  xpart_cede_rate,
  xpart_si_amt_pcur,
  xpart_si_amt_tcur,
  xpart_comm_amt_pcur,
  xpart_comm_amt_tcur,
  xpart_prem_amt_pcur,
  xpart_prem_amt_tcur,
  xpart_xols_code,
  xpart_agnt_agent_code,
  xpart_agnt_sht_desc,
  xpart_prxrd_code,
  xpart_xas_code,
  xpart_pol_cur_code,
  xpart_pol_cur_symbol,
  xpart_uwyr,
  xpart_pol_batch_no,
  xpart_pol_policy_no,
  xpart_pol_ren_endos_no,
  xpart_ipu_code,
  xpart_fiscal_year,
  xpart_scl_code,
  xpart_ggt_tran_no,
  xpart_tran_type,
  xpart_prrd_code,
  xpart_prev_cede_rate,
  xpart_xolp_code,
  xpart_trt_prem_tax_pcur,
  xpart_trpa_rei_prem_taxable,
  xpart_acc_posted,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY xpart_code ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_gin_xol_participations') }}
ORDER BY xpart_code, valid_from
