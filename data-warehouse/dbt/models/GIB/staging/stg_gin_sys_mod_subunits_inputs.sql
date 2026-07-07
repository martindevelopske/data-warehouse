-- source: GIB.tq_gis.gin_sys_mod_subunits_inputs  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'gsmsi_code') AS gsmsi_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'gsmsi_gsmsd_code') AS gsmsi_gsmsd_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'gsmsi_value') AS gsmsi_value,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'gsmsi_row') AS gsmsi_row,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'gsmsi_column') AS gsmsi_column,
  JSONExtractString(if(op = 'd', before_data, after_data), 'gsmsi_mode_code') AS gsmsi_mode_code,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'gin_sys_mod_subunits_inputs'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
