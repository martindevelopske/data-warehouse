-- source: GIB.tq_gis.gin_par_excess  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'par_code')  AS par_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'par_pol_batch_no') AS par_pol_batch_no,
  JSONExtractString(if(op = 'd', before_data, after_data), 'par_excess_amt') AS par_excess_amt,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'gin_par_excess'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
