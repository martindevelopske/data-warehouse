-- source: GIB.tq_gis.load_tran_to_del  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'trn_no')    AS trn_no,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'load_tran_to_del'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
