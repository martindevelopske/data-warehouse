-- source: GIB.tq_gis.gin_premrates_tab_params  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'prptm_code') AS prptm_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'prptm_grp_code') AS prptm_grp_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'prptm_position') AS prptm_position,
  JSONExtractString(if(op = 'd', before_data, after_data), 'prptm_prprm_code') AS prptm_prprm_code,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'gin_premrates_tab_params'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
