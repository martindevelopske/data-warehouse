-- source: GIB.tq_gis.gin_ren_policy_certs  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractString(if(op = 'd', before_data, after_data), 'polc_issue_dt') AS polc_issue_dt,
  JSONExtractString(if(op = 'd', before_data, after_data), 'polc_pol_policy_no') AS polc_pol_policy_no,
  JSONExtractString(if(op = 'd', before_data, after_data), 'polc_pol_ren_endos_no') AS polc_pol_ren_endos_no,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'polc_pol_batch_no') AS polc_pol_batch_no,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'polc_cer_cert_no') AS polc_cer_cert_no,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'polc_ct_code') AS polc_ct_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'polc_agnt_agent_code') AS polc_agnt_agent_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'polc_agnt_sht_desc') AS polc_agnt_sht_desc,
  JSONExtractString(if(op = 'd', before_data, after_data), 'polc_property_id') AS polc_property_id,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'polc_ipu_code') AS polc_ipu_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'polc_status') AS polc_status,
  JSONExtractString(if(op = 'd', before_data, after_data), 'polc_print_dt') AS polc_print_dt,
  JSONExtractString(if(op = 'd', before_data, after_data), 'polc_reason_cancelled') AS polc_reason_cancelled,
  JSONExtractString(if(op = 'd', before_data, after_data), 'polc_cancel_dt') AS polc_cancel_dt,
  JSONExtractString(if(op = 'd', before_data, after_data), 'polc_wef') AS polc_wef,
  JSONExtractString(if(op = 'd', before_data, after_data), 'polc_wet') AS polc_wet,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'polc_scl_code') AS polc_scl_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'polc_lot_id') AS polc_lot_id,
  JSONExtractString(if(op = 'd', before_data, after_data), 'polc_prefix') AS polc_prefix,
  JSONExtractString(if(op = 'd', before_data, after_data), 'pocl_postfix') AS pocl_postfix,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'polc_cert_year') AS polc_cert_year,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'polc_code') AS polc_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'polc_client_policy_no') AS polc_client_policy_no,
  JSONExtractString(if(op = 'd', before_data, after_data), 'polc_ct_sht_desc') AS polc_ct_sht_desc,
  JSONExtractString(if(op = 'd', before_data, after_data), 'polc_print_status') AS polc_print_status,
  JSONExtractString(if(op = 'd', before_data, after_data), 'polc_check_cert') AS polc_check_cert,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'polc_check_cancel') AS polc_check_cancel,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'gin_ren_policy_certs'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
