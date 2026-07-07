-- source: GIB.tq_gis.gin_introducer_batches  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'intrb_code') AS intrb_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'intrb_intro_code') AS intrb_intro_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'intrb_date_from') AS intrb_date_from,
  JSONExtractString(if(op = 'd', before_data, after_data), 'intrb_date_to') AS intrb_date_to,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'gin_introducer_batches'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
