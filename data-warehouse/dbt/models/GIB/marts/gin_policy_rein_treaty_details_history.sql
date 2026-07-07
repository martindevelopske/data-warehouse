-- source: stg_gin_policy_rein_treaty_details  pk: ptotp_code
SELECT
  ptotp_code,
  ptotp_pol_si_pcur,
  ptotp_pol_si_tcur,
  ptotp_trt_si_pcur,
  ptotp_trt_si_tcur,
  ptotp_pol_prem_pcur,
  ptotp_pol_prem_tcur,
  ptotp_trt_prem_pcur,
  ptotp_trt_prem_tcur,
  ptotp_qsh_comp_prem,
  ptotp_qsh_comp_share,
  ptotp_uwyr,
  ptotp_trt_comm_pcur,
  ptotp_trt_comm_tcur,
  ptotp_cession_pct,
  ptotp_rate,
  ptotp_pol_cur_code,
  ptotp_trt_cur_code,
  ptotp_exch_rate,
  ptotp_acpr_code,
  ptotp_acpr_sht_desc,
  ptotp_pol_policy_no,
  ptotp_pol_ren_endos_no,
  ptotp_pol_batch_no,
  ptotp_rei_code,
  ptotp_trt_code,
  ptotp_trt_sht_desc,
  ptotp_clt_scl_code,
  ptotp_pol_cur_symbol,
  ptotp_trt_cur_symbol,
  ptotp_prem_tax_pcur,
  ptotp_prem_tax_tcur,
  ptotp_comm_tax_pcur,
  ptotp_comm_tax_tcur,
  ptotp_ta_code,
  ptotp_as_code,
  ptotp_sect_code,
  ptotp_trs_code,
  ptotp_trs_sht_desc,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY ptotp_code ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_gin_policy_rein_treaty_details') }}
ORDER BY ptotp_code, valid_from
