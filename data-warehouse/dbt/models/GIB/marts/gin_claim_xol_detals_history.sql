-- source: stg_gin_claim_xol_detals  pk: cxd_code
SELECT
  cxd_code,
  cxd_claim_no,
  cxd_eve_code,
  cxd_eve_sht_desc,
  cxd_date,
  cxd_prepared_by,
  cxd_authorized,
  cxd_authorized_by,
  cxd_authorized_date,
  cxd_own_amount_paid,
  cxd_own_recovery_amt,
  cxd_own_salvage_amt,
  cxd_own_net_paid_amt,
  cxd_net_paid_bf,
  cxd_claim_year,
  cxd_process_date,
  cxd_scl_code,
  cxd_tot_own_paid,
  cxd_tot_own_salvage,
  cxd_tot_own_recovery,
  cxd_tot_net_own_paid,
  cxd_eve_net_paid,
  cxd_cat_code,
  cxd_cat_sht_desc,
  cxd_xol_type,
  cxd_xol_recovered_amt,
  cxd_ggt_trans_no,
  cxd_comp_ret_amount,
  cxd_cur_code,
  cxd_change_amount,
  cxd_recomputed,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY cxd_code ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_gin_claim_xol_detals') }}
ORDER BY cxd_code, valid_from
