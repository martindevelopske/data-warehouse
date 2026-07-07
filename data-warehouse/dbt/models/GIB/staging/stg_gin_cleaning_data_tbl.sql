-- source: GIB.tq_gis.gin_cleaning_data_tbl  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractString(if(op = 'd', before_data, after_data), 'pol_no')   AS pol_no,
  JSONExtractString(if(op = 'd', before_data, after_data), 'claimno')  AS claimno,
  JSONExtractString(if(op = 'd', before_data, after_data), 'errors')   AS errors,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'gin_cleaning_data_tbl'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
