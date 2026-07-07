-- source: GIB.tq_gis.gin_xol_arrgm_csl_order_rates  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'xolco_code') AS xolco_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'xolco_xas_code') AS xolco_xas_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'xolco_xolvm_code') AS xolco_xolvm_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'xolco_xolor_code') AS xolco_xolor_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'xolco_xolcg_code') AS xolco_xolcg_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'xolco_prem_rate') AS xolco_prem_rate,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'xolco_proft_comm_disc') AS xolco_proft_comm_disc,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'gin_xol_arrgm_csl_order_rates'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
