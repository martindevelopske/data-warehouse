-- source: stg_gin_print_cert_queue20190913  pk: pcq_pol_policy_no
SELECT
  pcq_pol_policy_no,
  pcq_pol_ren_endos_no,
  pcq_pol_batch_no,
  pcq_ipu_code,
  pcq_ct_code,
  pcq_ct_sht_desc,
  pcq_ipu_property_id,
  pcq_date_time,
  pcq_status,
  pcq_cert_no,
  pcq_good_for_print,
  pcq_cer_lot_id,
  pcq_agnt_agent_code,
  pcq_agnt_sht_desc,
  pcq_prefix,
  pcq_postfix,
  pcq_wet,
  pcq_polc_code,
  pcq_client_policy_no,
  pcq_cert_year,
  pcq_code,
  pcq_cert_wef_time,
  pcq_client_name,
  pcq_issued_by,
  pcq_covt_sht_desc,
  pcq_scl_code,
  pcq_capacity,
  pcq_agc_code,
  pcq_brn_code,
  pcq_done_by,
  pcq_tonnage,
  pcq_passenger_no,
  pcq_print_by,
  pcq_alloc_by,
  pqc_brn_code,
  pcq_alloc_error,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY pcq_pol_policy_no ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_gin_print_cert_queue20190913') }}
ORDER BY pcq_pol_policy_no, valid_from
