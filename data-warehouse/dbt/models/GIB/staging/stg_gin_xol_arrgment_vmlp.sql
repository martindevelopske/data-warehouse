-- source: GIB.tq_gis.gin_xol_arrgment_vmlp  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'xolvm_code') AS xolvm_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'xolvm_xas_code') AS xolvm_xas_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'xolvm_vmlp_name') AS xolvm_vmlp_name,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'xolvm_capacity') AS xolvm_capacity,
  JSONExtractString(if(op = 'd', before_data, after_data), 'xolvm_type') AS xolvm_type,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'gin_xol_arrgment_vmlp'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
