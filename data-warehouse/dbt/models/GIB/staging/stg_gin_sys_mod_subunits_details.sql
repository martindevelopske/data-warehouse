-- source: GIB.tq_gis.gin_sys_mod_subunits_details  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'gsmsd_code') AS gsmsd_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'gsmsd_gsms_code') AS gsmsd_gsms_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'gsmsd_name') AS gsmsd_name,
  JSONExtractString(if(op = 'd', before_data, after_data), 'gsmsd_prompt') AS gsmsd_prompt,
  JSONExtractString(if(op = 'd', before_data, after_data), 'gsmsd_type') AS gsmsd_type,
  JSONExtractString(if(op = 'd', before_data, after_data), 'gsmsd_order') AS gsmsd_order,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'gsmsd_parent') AS gsmsd_parent,
  JSONExtractString(if(op = 'd', before_data, after_data), 'gsmsd_more_dtls_appl') AS gsmsd_more_dtls_appl,
  JSONExtractString(if(op = 'd', before_data, after_data), 'gsmsd_more_dtls') AS gsmsd_more_dtls,
  JSONExtractString(if(op = 'd', before_data, after_data), 'gsmsd_root') AS gsmsd_root,
  JSONExtractString(if(op = 'd', before_data, after_data), 'gsmsd_more_dtls_required') AS gsmsd_more_dtls_required,
  JSONExtractString(if(op = 'd', before_data, after_data), 'gsmsd_query') AS gsmsd_query,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'gin_sys_mod_subunits_details'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
