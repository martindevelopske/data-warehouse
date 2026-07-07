-- source: stg_tex_certificates  pk: tc_code
SELECT
  tc_code,
  tc_allocated,
  tc_allocation_rmks,
  tc_cancellation_rmks,
  tc_cancelled,
  tc_cer_cert_no,
  tc_certificate_group,
  tc_cert_url,
  tc_client_email,
  tc_wet,
  tc_pol_policy_no,
  tc_prevcover_end_dt,
  tc_pcq_code,
  tc_request_number,
  tc_wef,
  tc_status_dt,
  tc_trans_no,
  tc_type_of_certificate,
  tc_validated,
  tc_validation_rmks,
  tc_vehicle_reg_no,
  tc_incoiming_request_id,
  tc_insurer_id,
  tc_pol_code,
  tc_risk_code,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY tc_code ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_tex_certificates') }}
ORDER BY tc_code, valid_from
