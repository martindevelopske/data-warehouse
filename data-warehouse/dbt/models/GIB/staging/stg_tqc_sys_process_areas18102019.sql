-- source: GIB.tq_gis.tqc_sys_process_areas18102019  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'sprca_code') AS sprca_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'sprca_sprc_code') AS sprca_sprc_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'sprca_area') AS sprca_area,
  JSONExtractString(if(op = 'd', before_data, after_data), 'sprca_sht_desc') AS sprca_sht_desc,
  JSONExtractString(if(op = 'd', before_data, after_data), 'sprca_visible') AS sprca_visible,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'tqc_sys_process_areas18102019'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
