-- source: stg_gin_claim_perils20191112  pk: clmp_cmb_claim_no
SELECT
  clmp_cmb_claim_no,
  clmp_per_pt_code,
  clmp_per_pt_sht_desc,
  clmp_type,
  clmp_limit_amt,
  clmp_excess_amt,
  clmp_reserve_amt,
  clmp_remarks,
  clmp_by,
  clmp_ggt_trans_no,
  clmp_tran_type,
  clmp_change_amt,
  clmp_authorised,
  clmp_date_authorised,
  clmp_authorised_by,
  clmp_per_desc,
  clmp_total_reserve,
  clmp_total_change,
  clmp_peril_lvl,
  clmp_peril_code,
  clmp_expire_on_claim,
  clmp_penalty_amt,
  clmp_multi_rate,
  clmp_deprprd_rate,
  clmp_penalty_appl,
  clmp_orig_reserve_amt,
  clmp_adj_amt,
  clmp_claim_amt,
  clmp_depr_amt,
  clmp_override,
  clmp_ssprm_code,
  clmp_claimant,
  clmp_reg_clmt_code,
  clmp_apco_code,
  clmp_reg_cld_code,
  clmp_transmittal_no,
  clmp_code,
  clmp_novice_excess_amt,
  clmp_liab_admission,
  clmp_liab_date,
  clmp_main_per_code,
  clmp_per_rate,
  clmp_main_per_desc,
  clmp_main_per_sht_desc,
  clmp_close_date,
  clmp_status_date,
  clmp_claim_status,
  clmp_liab_conditional,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY clmp_cmb_claim_no ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_gin_claim_perils20191112') }}
ORDER BY clmp_cmb_claim_no, valid_from
