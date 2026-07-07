-- source: stg_gin_prem_retentions  pk: pret_code
SELECT
  pret_code,
  pret_clt_rei_code,
  pret_clt_trt_code,
  pret_trt_sht_desc,
  pret_clt_scl_code,
  pret_resv_amt,
  pret_resv_date,
  pret_resv_uw_year,
  pret_release_uw_year,
  pret_pol_policy_no,
  pret_pol_ren_endos_no,
  pret_pol_batch_no,
  pret_release_date,
  pret_release_int,
  pret_whtx,
  pret_resv_acpr_code,
  pret_resv_acpr_sht_desc,
  part_resv_percentage,
  part_release_acpr_sht_desc,
  pret_release_acpr_code,
  pret_ta_code,
  pret_as_code,
  pret_rei_code,
  pret_pol_cur_code,
  pret_trt_cur_code,
  pret_agnt_agent_code,
  pret_agnt_sht_desc,
  pret_ggt_tran_no,
  pret_trs_code,
  pret_trs_sht_desc,
  pret_prrd_code,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY pret_code ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_gin_prem_retentions') }}
ORDER BY pret_code, valid_from
