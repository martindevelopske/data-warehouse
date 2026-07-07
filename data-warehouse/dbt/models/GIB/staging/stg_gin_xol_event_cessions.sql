-- source: GIB.tq_gis.gin_xol_event_cessions  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'xolevc_code') AS xolevc_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'xolevc_xols_code') AS xolevc_xols_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'xolevc_eve_code') AS xolevc_eve_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'xolevc_eve_sht_desc') AS xolevc_eve_sht_desc,
  JSONExtractString(if(op = 'd', before_data, after_data), 'xolevc_tran_date') AS xolevc_tran_date,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'xolevc_amount') AS xolevc_amount,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'xolevc_xas_code') AS xolevc_xas_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'xolevc_xol_code') AS xolevc_xol_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'xolevc_layer') AS xolevc_layer,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'xolevc_tocede') AS xolevc_tocede,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'xolevc_excess') AS xolevc_excess,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'gin_xol_event_cessions'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
