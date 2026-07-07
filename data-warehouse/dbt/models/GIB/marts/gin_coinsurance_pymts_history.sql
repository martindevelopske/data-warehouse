-- source: stg_gin_coinsurance_pymts  pk: coinp_code
SELECT
  coinp_code,
  coinp_agn_code,
  coinp_date,
  coinp_amt,
  coinp_fee_amt,
  coinp_paid,
  coinp_paid_chq_date,
  coinp_paid_chq_no,
  coinp_trans_no,
  coinp_brn_code,
  coinp_bru_code,
  coinp_prepared_by,
  coinp_authorized,
  coinp_authorized_by,
  coinp_authorize_date,
  coinp_cr_mtran_no,
  coinp_dr_mtran_no,
  coinp_cr_ref_no,
  coinp_dr_ref_no,
  coinp_ref_no,
  coinp_net_amt,
  coinp_checked,
  coinp_cur_code,
  coinp_act_type,
  coinp_com_amt,
  coinp_surv_amt,
  coinp_withdrawn_by,
  coinp_withdrawn,
  coinp_withdraw_date,
  coinp_client_code,
  coinp_vat,
  coinp_whtax,
  coinp_other_com_charges,
  coinp_premium_tax,
  coinp_other_client_deductibles,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY coinp_code ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_gin_coinsurance_pymts') }}
ORDER BY coinp_code, valid_from
