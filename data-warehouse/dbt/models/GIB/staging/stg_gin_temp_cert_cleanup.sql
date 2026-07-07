-- source: GIB.tq_gis.gin_temp_cert_cleanup  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'gtc_apcd_code') AS gtc_apcd_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'gtc_ipu_code') AS gtc_ipu_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'gtc_pol_batch_no') AS gtc_pol_batch_no,
  JSONExtractString(if(op = 'd', before_data, after_data), 'gtc_pol_policy_no') AS gtc_pol_policy_no,
  JSONExtractString(if(op = 'd', before_data, after_data), 'gtc_pol_ren_endos_no') AS gtc_pol_ren_endos_no,
  JSONExtractString(if(op = 'd', before_data, after_data), 'gtc_property_id') AS gtc_property_id,
  JSONExtractString(if(op = 'd', before_data, after_data), 'gtc_validation_rmks') AS gtc_validation_rmks,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'gin_temp_cert_cleanup'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
