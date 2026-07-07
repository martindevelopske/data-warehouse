-- source: GIB.tq_gis.gin_boil_excess  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'boil_code') AS boil_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'boil_pol_batch_no') AS boil_pol_batch_no,
  JSONExtractString(if(op = 'd', before_data, after_data), 'boil_excess_amt') AS boil_excess_amt,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'boil_ipu_code') AS boil_ipu_code,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'gin_boil_excess'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
