-- source: GIB.tq_gis.tqc_user_group_categories_300724  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'usr_code')  AS usr_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'usr_group_type') AS usr_group_type,
  JSONExtractString(if(op = 'd', before_data, after_data), 'usr_type_sht_desc') AS usr_type_sht_desc,
  JSONExtractString(if(op = 'd', before_data, after_data), 'usr_id_serial_format') AS usr_id_serial_format,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'usr_branch_code') AS usr_branch_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'usr_type_id') AS usr_type_id,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'tqc_user_group_categories_300724'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
