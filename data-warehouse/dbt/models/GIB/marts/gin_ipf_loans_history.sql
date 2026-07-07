-- source: stg_gin_ipf_loans  pk: ipfl_code
SELECT
  ipfl_code,
  ipfl_risk_id,
  ipfl_clnt_id_no,
  ipfl_clnt_phone_no,
  ipfl_clnt_email_no,
  ipfl_ref_no,
  ipfl_si_amt,
  ipfl_comp_prem_amt,
  ipfl_comp_deposit_amt,
  ipfl_pol_batch_no,
  ipfl_ipu_code,
  ipfl_quot_code,
  ipfl_qr_code,
  ipfl_date,
  ipfl_status,
  ipfl_status_chng_date,
  ipfl_new_policy,
  ipfl_clnt_name,
  ipfl_lds_code,
  ipfl_ipay_ref_no,
  ipfl_payment_amt,
  ipfl_barcode_submited,
  ipfl_defaulted_amt,
  ipfl_downgrade_date,
  ipfl_downgr_notifsent,
  ipfl_canc_pol_batch_no,
  ipfl_reject_reason,
  ipfl_clnt_code,
  ipfl_prs_code,
  ipfl_clnt_type,
  ipfl_other_remarks,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY ipfl_code ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_gin_ipf_loans') }}
ORDER BY ipfl_code, valid_from
