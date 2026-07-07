-- source: GIB.tq_gis.gin_budget_tran_types  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractString(if(op = 'd', before_data, after_data), 'gbtt_tran_type') AS gbtt_tran_type,
  JSONExtractString(if(op = 'd', before_data, after_data), 'gbtt_tran_desc') AS gbtt_tran_desc,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'gin_budget_tran_types'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
