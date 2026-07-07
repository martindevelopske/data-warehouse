-- source: GIB.tq_gis.gin_eequip_excess  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'eeq_code')  AS eeq_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'eeq_ipu_code') AS eeq_ipu_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'eeq_excess_amt') AS eeq_excess_amt,
  JSONExtractString(if(op = 'd', before_data, after_data), 'eeq_excess_minimum') AS eeq_excess_minimum,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'eeq_qr_code') AS eeq_qr_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'eeq_qsr_code') AS eeq_qsr_code,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'gin_eequip_excess'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
