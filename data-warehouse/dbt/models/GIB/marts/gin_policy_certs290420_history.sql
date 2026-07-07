-- source: stg_gin_policy_certs290420  pk: polc_issue_dt
SELECT
  polc_issue_dt,
  polc_pol_policy_no,
  polc_pol_ren_endos_no,
  polc_pol_batch_no,
  polc_cer_cert_no,
  polc_ct_code,
  polc_agnt_agent_code,
  polc_agnt_sht_desc,
  polc_property_id,
  polc_ipu_code,
  polc_status,
  polc_print_dt,
  polc_reason_cancelled,
  polc_cancel_dt,
  polc_wef,
  polc_wet,
  polc_scl_code,
  polc_lot_id,
  polc_prefix,
  pocl_postfix,
  polc_cert_year,
  polc_code,
  polc_client_policy_no,
  polc_ct_sht_desc,
  polc_print_status,
  polc_check_cert,
  polc_check_cancel,
  polc_ipu_id,
  polc_prp_code,
  pocl_covt_sht_desc,
  pocl_agc_code,
  polc_brn_code,
  polc_signed,
  polc_signed_by,
  polc_signed_date,
  polc_return_date,
  polc_return_prep_by,
  polc_return_remarks,
  polc_returned,
  polc_tonnage,
  polc_passenger_no,
  polc_alloc_by,
  polc_agc_code,
  polc_show_ct,
  polc_conoil,
  polc_cancelled_by,
  polc_loaded,
  polc_endos_diff_amt,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY polc_issue_dt ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_gin_policy_certs290420') }}
ORDER BY polc_issue_dt, valid_from
