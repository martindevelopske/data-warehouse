-- source: stg_gin_pre_dibit_prem_retentions  pk: ppret_clt_rei_code
SELECT
  ppret_clt_rei_code,
  ppret_clt_trt_code,
  ppret_trt_sht_desc,
  ppret_clt_scl_code,
  ppret_resv_amt,
  ppret_resv_date,
  ppret_resv_uw_year,
  ppret_release_uw_year,
  ppret_pol_policy_no,
  ppret_pol_ren_endos_no,
  ppret_pol_batch_no,
  ppret_release_date,
  ppret_release_int,
  ppret_whtx,
  ppret_resv_acpr_code,
  ppret_resv_acpr_sht_desc,
  part_resv_percentage,
  part_release_acpr_sht_desc,
  ppret_release_acpr_code,
  ppret_ta_code,
  ppret_as_code,
  ppret_rei_code,
  ppret_pol_cur_code,
  ppret_trt_cur_code,
  ppret_agnt_agent_code,
  ppret_agnt_sht_desc,
  ppret_ggt_tran_no,
  ppret_trs_code,
  ppret_trs_sht_desc,
  ppret_code,
  ppret_prrd_code,
  ppret_pdp_code,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY ppret_clt_rei_code ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_gin_pre_dibit_prem_retentions') }}
ORDER BY ppret_clt_rei_code, valid_from
