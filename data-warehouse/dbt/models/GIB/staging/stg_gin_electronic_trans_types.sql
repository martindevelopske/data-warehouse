-- source: GIB.tq_gis.gin_electronic_trans_types  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractString(if(op = 'd', before_data, after_data), 'etr_trans_code') AS etr_trans_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'etr_trans_type') AS etr_trans_type,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'gin_electronic_trans_types'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
