-- source: GIB.tq_gis.hte_gin_cover_types  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractString(if(op = 'd', before_data, after_data), 'covt_downgrade_on_sus') AS covt_downgrade_on_sus,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'covt_min_si') AS covt_min_si,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'rn_')       AS rn_,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'covt_code') AS covt_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'covt_sht_desc') AS covt_sht_desc,
  JSONExtractString(if(op = 'd', before_data, after_data), 'covt_downgrade_on_sus_to') AS covt_downgrade_on_sus_to,
  JSONExtractString(if(op = 'd', before_data, after_data), 'covt_desc') AS covt_desc,
  JSONExtractString(if(op = 'd', before_data, after_data), 'covt_details') AS covt_details,
  JSONExtractString(if(op = 'd', before_data, after_data), 'covt_web_sht_desc') AS covt_web_sht_desc,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'hte_gin_cover_types'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
