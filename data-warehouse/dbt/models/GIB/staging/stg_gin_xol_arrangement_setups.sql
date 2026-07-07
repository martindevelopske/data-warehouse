-- source: GIB.tq_gis.gin_xol_arrangement_setups  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'xas_code')  AS xas_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'xas_retention_limit') AS xas_retention_limit,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'xas_uwyr')  AS xas_uwyr,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'xas_xta_code') AS xas_xta_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'xas_authorized') AS xas_authorized,
  JSONExtractString(if(op = 'd', before_data, after_data), 'xas_authorized_by') AS xas_authorized_by,
  JSONExtractString(if(op = 'd', before_data, after_data), 'xas_prepared_by') AS xas_prepared_by,
  JSONExtractString(if(op = 'd', before_data, after_data), 'xas_prepared_date') AS xas_prepared_date,
  JSONExtractString(if(op = 'd', before_data, after_data), 'xas_authorized_date') AS xas_authorized_date,
  JSONExtractString(if(op = 'd', before_data, after_data), 'xas_cur_symbol') AS xas_cur_symbol,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'xas_cur_code') AS xas_cur_code,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'gin_xol_arrangement_setups'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
