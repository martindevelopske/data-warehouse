-- source: stg_gin_gis_transmitals  pk: ggts_tran_no
SELECT
  ggts_tran_no,
  ggts_pol_policy_no,
  ggts_cmb_claim_no,
  ggts_pol_batch_no,
  ggts_done_by,
  ggts_done_date,
  ggts_uw_clm_tran,
  ggts_pol_renewal_batch,
  ggts_tran_ref_no,
  ggts_amt,
  ggts_rct_amt,
  ggts_pol_prev_batch_no,
  ggts_reupdated,
  ggts_qp_code,
  ggts_quot_code,
  ggts_quot_no,
  ggts_clmp_code,
  ggts_ipay_ref_no,
  ggts_ipay_status,
  ggts_status_date,
  ggts_csd_code,
  ggts_ipay_alphanumeric,
  ggts_qr_code,
  ggts_qr_code_generated,
  ggts_qr_code_url,
  ggts_paid,
  ggts_mpesa_ref,
  ggts_mpesa_phone,
  ggts_mpesa_amount,
  ggts_payment_date,
  ggts_cert_issued,
  ggts_cert_issue_date,
  ggts_retries,
  ggts_cert_ins_responce,
  ggts_issue_cert,
  ggts_valuation_sent,
  ggts_valuation_email_id,
  ggts_valuation_sent_date,
  quotation_quot_code,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY ggts_tran_no ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_gin_gis_transmitals') }}
ORDER BY ggts_tran_no, valid_from
