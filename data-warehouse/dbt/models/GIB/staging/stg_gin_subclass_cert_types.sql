-- source: GIB.tq_gis.gin_subclass_cert_types  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'sct_ct_code') AS sct_ct_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'sct_scl_code') AS sct_scl_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'sct_ct_sht_desc') AS sct_ct_sht_desc,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'sct_covt_code') AS sct_covt_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'sct_covt_sht_desc') AS sct_covt_sht_desc,
  JSONExtractString(if(op = 'd', before_data, after_data), 'sct_report_name') AS sct_report_name,
  JSONExtractString(if(op = 'd', before_data, after_data), 'sct_type') AS sct_type,
  JSONExtractString(if(op = 'd', before_data, after_data), 'sct_wax')  AS sct_wax,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'sct_acrt_code') AS sct_acrt_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'sct_abt_code') AS sct_abt_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'sct_tonnage_appl') AS sct_tonnage_appl,
  JSONExtractString(if(op = 'd', before_data, after_data), 'sct_passenger_capacity_appl') AS sct_passenger_capacity_appl,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'sct_code')  AS sct_code,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'gin_subclass_cert_types'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
