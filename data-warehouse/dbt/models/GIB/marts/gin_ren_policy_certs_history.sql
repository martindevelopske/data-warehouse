-- source: stg_gin_ren_policy_certs  pk: polc_code
SELECT
  polc_code,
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
  polc_client_policy_no,
  polc_ct_sht_desc,
  polc_print_status,
  polc_check_cert,
  polc_check_cancel,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY polc_code ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_gin_ren_policy_certs') }}
ORDER BY polc_code, valid_from
