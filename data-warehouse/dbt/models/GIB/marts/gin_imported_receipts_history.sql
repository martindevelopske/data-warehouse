-- source: stg_gin_imported_receipts  pk: imr_code
SELECT
  imr_code,
  imr_ref_no,
  imr_payee,
  imr_trans_date,
  imr_payment_mode,
  imr_control_account,
  imr_narration,
  imr_currency,
  imr_agent_code,
  imr_branch,
  imr_paid_amount,
  imr_lta_amount,
  imr_lta_wthx,
  imr_training_levy,
  imr_stamp_duty,
  imr_wthx,
  imr_commission_levy,
  imr_commission,
  imr_vat,
  imr_phcf,
  imr_agency_fee_amt,
  imr_policy_fee,
  imr_exceptions,
  imr_transferred,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY imr_code ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_gin_imported_receipts') }}
ORDER BY imr_code, valid_from
