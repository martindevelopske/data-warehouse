-- source: GIB.tq_gis.gin_xol_classes14022020  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'xolc_scl_code') AS xolc_scl_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'xolc_xas_code') AS xolc_xas_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'xolc_xta_code') AS xolc_xta_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'xolc_min_limit') AS xolc_min_limit,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'xolc_max_limit') AS xolc_max_limit,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'xolc_gross_net_prem_inc') AS xolc_gross_net_prem_inc,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'xolc_incurred_loss') AS xolc_incurred_loss,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'xolc_rate') AS xolc_rate,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'xolc_adj_rate') AS xolc_adj_rate,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'xolc_code') AS xolc_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'xolc_max_layer') AS xolc_max_layer,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'xolc_xols_code') AS xolc_xols_code,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'gin_xol_classes14022020'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
