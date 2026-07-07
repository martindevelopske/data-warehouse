-- source: GIB.tq_gis.gin_aviation_details  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'avd_code')  AS avd_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'avd_liability') AS avd_liability,
  JSONExtractString(if(op = 'd', before_data, after_data), 'avd_interest') AS avd_interest,
  JSONExtractString(if(op = 'd', before_data, after_data), 'avd_situation') AS avd_situation,
  JSONExtractString(if(op = 'd', before_data, after_data), 'avd_sum_insured') AS avd_sum_insured,
  JSONExtractString(if(op = 'd', before_data, after_data), 'avd_type') AS avd_type,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'avd_ipu_code') AS avd_ipu_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'avd_pol_batch_no') AS avd_pol_batch_no,
  JSONExtractString(if(op = 'd', before_data, after_data), 'avd_cert_no') AS avd_cert_no,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'avd_qr_code') AS avd_qr_code,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'gin_aviation_details'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
