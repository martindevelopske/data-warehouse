-- source: GIB.tq_gis.tqc_sys_process_sub_areas18102019  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'sprsa_code') AS sprsa_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'sprsa_sprca_code') AS sprsa_sprca_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'sprsa_sprc_code') AS sprsa_sprc_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'sprsa_sub_area') AS sprsa_sub_area,
  JSONExtractString(if(op = 'd', before_data, after_data), 'sprsa_type') AS sprsa_type,
  JSONExtractString(if(op = 'd', before_data, after_data), 'sprsa_sht_desc') AS sprsa_sht_desc,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'sprsa_default_usr_code') AS sprsa_default_usr_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'sprsa_visible') AS sprsa_visible,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'tqc_sys_process_sub_areas18102019'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
