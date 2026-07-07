-- source: GIB.tq_gis.aki_cert_cancellation_log  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'accl_code') AS accl_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'accl_contra_pol_batch_no') AS accl_contra_pol_batch_no,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'accl_cert_pol_batch_no') AS accl_cert_pol_batch_no,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'accl_ipu_code') AS accl_ipu_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'accl_apcd_code') AS accl_apcd_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'accl_not_cancelled_reason') AS accl_not_cancelled_reason,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'aki_cert_cancellation_log'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
