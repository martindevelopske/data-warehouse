-- source: GIB.tq_gis.gin_cert_types  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'ct_code')   AS ct_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'ct_sht_desc') AS ct_sht_desc,
  JSONExtractString(if(op = 'd', before_data, after_data), 'ct_desc')  AS ct_desc,
  JSONExtractString(if(op = 'd', before_data, after_data), 'ct_report_name') AS ct_report_name,
  JSONExtractString(if(op = 'd', before_data, after_data), 'ct_type')  AS ct_type,
  JSONExtractString(if(op = 'd', before_data, after_data), 'ct_cert_type') AS ct_cert_type,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'ct_reorder_level') AS ct_reorder_level,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'ct_reorder_timeline') AS ct_reorder_timeline,
  JSONExtractString(if(op = 'd', before_data, after_data), 'ct_status') AS ct_status,
  JSONExtractString(if(op = 'd', before_data, after_data), 'ct_pass_dep') AS ct_pass_dep,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'ct_max_pass') AS ct_max_pass,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'ct_min_pass') AS ct_min_pass,
  JSONExtractString(if(op = 'd', before_data, after_data), 'ct_narration') AS ct_narration,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'gin_cert_types'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
