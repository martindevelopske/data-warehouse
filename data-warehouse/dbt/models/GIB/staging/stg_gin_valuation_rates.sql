-- source: GIB.tq_gis.gin_valuation_rates  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'vr_code')   AS vr_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'vr_spr_code') AS vr_spr_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'vr_rate_type') AS vr_rate_type,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'vr_amount') AS vr_amount,
  JSONExtractString(if(op = 'd', before_data, after_data), 'vr_wef')   AS vr_wef,
  JSONExtractString(if(op = 'd', before_data, after_data), 'vr_wet')   AS vr_wet,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'vr_scl_code') AS vr_scl_code,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'gin_valuation_rates'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
