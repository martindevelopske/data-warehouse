-- source: GIB.tq_gis.gin_gis_gl_accts_groups  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'gggap_code') AS gggap_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'ggap_sht_desc') AS ggap_sht_desc,
  JSONExtractString(if(op = 'd', before_data, after_data), 'gggap_desc') AS gggap_desc,
  JSONExtractString(if(op = 'd', before_data, after_data), 'gggap_authorised') AS gggap_authorised,
  JSONExtractString(if(op = 'd', before_data, after_data), 'gggap_authorised_by') AS gggap_authorised_by,
  JSONExtractString(if(op = 'd', before_data, after_data), 'gggap_authorised_date') AS gggap_authorised_date,
  JSONExtractString(if(op = 'd', before_data, after_data), 'gggap_sht_desc') AS gggap_sht_desc,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'gin_gis_gl_accts_groups'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
