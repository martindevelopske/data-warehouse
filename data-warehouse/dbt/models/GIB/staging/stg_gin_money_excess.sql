-- source: GIB.tq_gis.gin_money_excess  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'mone_code') AS mone_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'mone_ipu_code') AS mone_ipu_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'mone_excess_amt') AS mone_excess_amt,
  JSONExtractString(if(op = 'd', before_data, after_data), 'mone_excess_minimum') AS mone_excess_minimum,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'gin_money_excess'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
