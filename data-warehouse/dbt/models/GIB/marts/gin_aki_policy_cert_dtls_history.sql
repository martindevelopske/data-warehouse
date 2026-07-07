-- source: stg_gin_aki_policy_cert_dtls  pk: apcd_code
SELECT
  apcd_code,
  apcd_ipu_code,
  apcd_pol_batch_no,
  apcd_pcq_code,
  apcd_pol_policy_no,
  apcd_pol_ren_endos_no,
  apcd_cer_cert_no,
  apcd_validated,
  apcd_cert_allocated,
  apcd_cert_cancelled,
  apcd_cer_validation_rmks,
  apcd_cer_allocation_rmks,
  apcd_cer_cancellation_rmks,
  apcd_trans_no,
  apcd_clnt_email,
  apcd_request_number,
  apcd_cer_cert_url,
  apcd_prevcover_end_dt,
  apcd_status_dt,
  apcd_polc_code,
  apcd_wef,
  apcd_wet,
  apcd_ct_code,
  apcd_ct_sht_desc,
  apcd_property_id,
  apcd_issue_dt,
  apcd_cancel_dt,
  apcd_issued_by,
  apcd_cancelled_by,
  apcd_loaded,
  apcd_validation_appr_rmks,
  apcd_vehicle_inspected,
  apcd_logbook_verified,
  apcd_verified_by,
  apcd_vehicle_verified,
  apcd_verific_apprvstatus,
  apcd_gpe_code,
  apcd_ipu_id,
  apcd_payment_ref_no,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY apcd_code ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_gin_aki_policy_cert_dtls') }}
ORDER BY apcd_code, valid_from
