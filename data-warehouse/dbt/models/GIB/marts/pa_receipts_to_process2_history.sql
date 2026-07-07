-- source: stg_pa_receipts_to_process2  pk: prm_code
SELECT
  prm_code,
  prm_pol_batch_no,
  prm_date,
  prm_amt,
  pol_instlmt_prem,
  pol_instlmt_amt,
  pol_os_prem_bal_amt,
  prm_pol_policy_no,
  pol_ren_endos_no,
  prm_receipt_no,
  prm_receipt_date,
  prm_allocated_amt,
  prm_refund_amt,
  prm_prem_pymt_amt,
  prm_remarks,
  prm_authorised,
  prm_authorised_by,
  prm_source,
  prm_loading_remarks,
  prm_error_message,
  pol_policy_status,
  pol_current_status,
  pol_authosrised,
  pol_os_instlmt_no,
  pol_tot_instlmt,
  pol_freq_of_payment,
  pol_paid_to_date,
  processed,
  batchno,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY prm_code ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_pa_receipts_to_process2') }}
ORDER BY prm_code, valid_from
