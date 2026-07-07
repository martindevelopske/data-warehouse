-- source: GIB.tq_gis.api_web_insured_limits_rec  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'pilw_code') AS pilw_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'pilw_ipuw_ipu_code') AS pilw_ipuw_ipu_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'pilw_sect_sht_desc') AS pilw_sect_sht_desc,
  JSONExtractString(if(op = 'd', before_data, after_data), 'pilw_sect_desc') AS pilw_sect_desc,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'pilw_limit_amt') AS pilw_limit_amt,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'pilw_prem_rate') AS pilw_prem_rate,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'pilw_free_limit') AS pilw_free_limit,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'pilw_prem_amt') AS pilw_prem_amt,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'pilw_ipuw_code') AS pilw_ipuw_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'pilw_min_prem_amt') AS pilw_min_prem_amt,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'api_web_insured_limits_rec'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
