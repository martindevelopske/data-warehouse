-- source: GIB.tq_gis.gin_xol_cat_cessions  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'xolcat_code') AS xolcat_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'xolcat_xols_code') AS xolcat_xols_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'xolcat_cat_code') AS xolcat_cat_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'xolcat_cat_sht_desc') AS xolcat_cat_sht_desc,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'xolcat_year') AS xolcat_year,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'xolcat_amount') AS xolcat_amount,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'xolcat_xas_code') AS xolcat_xas_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'xolcat_xol_code') AS xolcat_xol_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'xolcat_layer') AS xolcat_layer,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'xolcat_tocede') AS xolcat_tocede,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'xolcat_excess') AS xolcat_excess,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'gin_xol_cat_cessions'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
