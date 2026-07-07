-- source: GIB.tq_gis.gin_web_premier_grouping  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'gpg_code')  AS gpg_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'gpg_name') AS gpg_name,
  JSONExtractString(if(op = 'd', before_data, after_data), 'gpg_desc') AS gpg_desc,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'gpg_sect_code') AS gpg_sect_code,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'gin_web_premier_grouping'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
