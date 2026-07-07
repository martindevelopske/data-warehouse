-- source: stg_gin_ggt_duplicates_del  pk: ggt_doc_ref
SELECT
  ggt_doc_ref,
  ggt_trans_no,
  ggt_pol_policy_no,
  ggt_cmb_claim_no,
  ggt_pro_code,
  ggt_pol_batch_no,
  ggt_pro_sht_desc,
  ggt_btr_trans_code,
  ggt_done_by,
  ggt_done_date,
  ggt_client_policy_number,
  ggt_uw_clm_tran,
  ggt_trans_date,
  ggt_trans_authorised,
  ggt_trans_authorised_by,
  ggt_trans_authorise_date,
  ggt_old_tran_no,
  ggt_effective_date,
  ggt_risk_grp_code,
  ggt_sch_status,
  ggt_sch_auth_by,
  ggt_sch_status_dt,
  ggt_edp_checked,
  ggt_edp_checked_by,
  ggt_edp_check_dt,
  ggt_other_sys_ref,
  ggt_rcc_code,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY ggt_doc_ref ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_gin_ggt_duplicates_del') }}
ORDER BY ggt_doc_ref, valid_from
