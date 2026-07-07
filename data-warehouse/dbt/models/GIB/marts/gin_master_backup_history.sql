-- source: stg_gin_master_backup  pk: mtran_no
SELECT
  mtran_no,
  mtran_date,
  mtran_ref_no,
  mtran_other_ref,
  mtran_tran_type,
  mtran_dc,
  mtran_control_acc,
  mtran_client_type,
  mtran_client_code,
  mtran_amount,
  mtran_balance,
  mtran_pol_batch_no,
  mtran_cmb_claim_no,
  mtran_narrations,
  mtran_doc_date,
  mtran_scl_code,
  mtran_rei_code,
  mtran_client_polcy_no,
  mtran_pol_ren_endos_no,
  mtran_prp_code,
  mtran_ggt_tran_no,
  mtran_authorised,
  mtran_date_authorized,
  mtran_authorised_by,
  mtran_acct_code,
  mtran_pro_sht_desc,
  mtran_pro_code,
  mtran_net_amt,
  mtran_posting_date,
  mtran_origin,
  mtran_btr_trans_code,
  mtran_cur_code,
  mtran_cur_symbol,
  mtran_cur_rate,
  mtran_tl,
  mtran_sd,
  mtran_whtx,
  mtran_extras,
  mtran_commission,
  mtran_settlement,
  mtran_payee,
  mtran_phfund,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY mtran_no ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_gin_master_backup') }}
ORDER BY mtran_no, valid_from
