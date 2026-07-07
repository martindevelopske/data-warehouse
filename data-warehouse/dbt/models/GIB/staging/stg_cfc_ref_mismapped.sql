-- source: GIB.tq_gis.cfc_ref_mismapped  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractString(if(op = 'd', before_data, after_data), 'xcfcpolno') AS xcfcpolno,
  JSONExtractString(if(op = 'd', before_data, after_data), 'actualpolno') AS actualpolno,
  JSONExtractString(if(op = 'd', before_data, after_data), 'polno_new') AS polno_new,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'cfc_ref_mismapped'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
