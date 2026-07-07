-- source: stg_gin_withholdingtax_payments  pk: withtp_code
SELECT
  withtp_code,
  withtp_agn_code,
  withtp_date,
  withtp_amt,
  withtp_paid,
  withtp_paid_chq_date,
  withtp_paid_chq_no,
  withtp_paid_vchr_no,
  withtp_trans_no,
  withtp_brn_code,
  withtp_bru_code,
  withtp_prepared_by,
  withtp_authorized,
  withtp_authorized_by,
  withtp_authorize_date,
  withtp_cr_mtran_no,
  withtp_dr_mtran_no,
  withtp_cr_ref_no,
  withtp_dr_ref_no,
  withtp_checked,
  withtp_cur_code,
  withtp_act_type,
  withtp_scl_code,
  withtp_vapdt_code,
  withtp_withdrawn_by,
  withtp_withdraw_date,
  withtp_withdrawn,
  withtp_claim_no,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY withtp_code ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_gin_withholdingtax_payments') }}
ORDER BY withtp_code, valid_from
