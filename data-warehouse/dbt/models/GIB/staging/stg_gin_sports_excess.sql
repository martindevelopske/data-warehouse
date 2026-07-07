-- source: GIB.tq_gis.gin_sports_excess  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'sprte_code') AS sprte_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'sprte_ipu_code') AS sprte_ipu_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'sprte_excess_amt') AS sprte_excess_amt,
  JSONExtractString(if(op = 'd', before_data, after_data), 'sprte_excess_minimum') AS sprte_excess_minimum,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'gin_sports_excess'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
