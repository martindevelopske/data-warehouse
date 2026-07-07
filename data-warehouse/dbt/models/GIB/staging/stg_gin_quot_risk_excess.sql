-- source: GIB.tq_gis.gin_quot_risk_excess  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'qre_qr_code') AS qre_qr_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'qre_excesses') AS qre_excesses,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'qre_code')  AS qre_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'code')      AS code,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'gin_quot_risk_excess'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
