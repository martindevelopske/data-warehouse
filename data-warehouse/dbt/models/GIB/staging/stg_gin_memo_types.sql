-- source: GIB.tq_gis.gin_memo_types  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'mtyp_code') AS mtyp_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'mtyp_memo_type') AS mtyp_memo_type,
  JSONExtractString(if(op = 'd', before_data, after_data), 'mtyp_appl_lvl') AS mtyp_appl_lvl,
  JSONExtractString(if(op = 'd', before_data, after_data), 'mtyp_status') AS mtyp_status,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'gin_memo_types'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
