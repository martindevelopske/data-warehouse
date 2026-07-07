-- source: stg_gin_policy_exceptions  pk: gpe_code
SELECT
  gpe_code,
  gpe_gge_code,
  gpe_pol_batch_no,
  gpe_pol_policy_no,
  gpe_exception_by,
  gpe_authorised,
  gpe_authorised_by,
  gpe_authorised_date,
  gpe_ipu_code,
  gpe_trn_date,
  gpe_tran_no,
  gpe_tran_type,
  gpe_agnt_agent_code,
  gpe_agnt_sht_desc,
  gpe_uw_decision,
  gpe_set_standard,
  gpe_used_standard,
  gpe_description,
  gpe_rei_code,
  gpe_claim_no,
  gpe_clm_uw_lvl,
  gpe_quot_code,
  gpe_sect_code,
  gpe_quot_no,
  gpe_mtran_no,
  gpe_acc_balance,
  gpe_qr_code,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY gpe_code ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_gin_policy_exceptions') }}
ORDER BY gpe_code, valid_from
