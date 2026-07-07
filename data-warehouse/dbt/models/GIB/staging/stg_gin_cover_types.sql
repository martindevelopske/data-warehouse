-- source: GIB.tq_gis.gin_cover_types  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'covt_code') AS covt_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'covt_sht_desc') AS covt_sht_desc,
  JSONExtractString(if(op = 'd', before_data, after_data), 'covt_desc') AS covt_desc,
  JSONExtractString(if(op = 'd', before_data, after_data), 'covt_details') AS covt_details,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'covt_min_si') AS covt_min_si,
  JSONExtractString(if(op = 'd', before_data, after_data), 'covt_downgrade_on_sus') AS covt_downgrade_on_sus,
  JSONExtractString(if(op = 'd', before_data, after_data), 'covt_downgrade_on_sus_to') AS covt_downgrade_on_sus_to,
  JSONExtractString(if(op = 'd', before_data, after_data), 'covt_web_sht_desc') AS covt_web_sht_desc,
  JSONExtractString(if(op = 'd', before_data, after_data), 'covt_web_show') AS covt_web_show,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'covt_version') AS covt_version,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'covt_organization_code') AS covt_organization_code,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'gin_cover_types'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
