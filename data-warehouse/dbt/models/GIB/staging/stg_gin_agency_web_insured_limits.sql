-- source: GIB.tq_gis.gin_agency_web_insured_limits  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'awl_code')  AS awl_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'awl_ipu_code') AS awl_ipu_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'awl_sect_sht_desc') AS awl_sect_sht_desc,
  JSONExtractString(if(op = 'd', before_data, after_data), 'awl_sect_desc') AS awl_sect_desc,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'awl_limit_amt') AS awl_limit_amt,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'awl_brk_code') AS awl_brk_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'awl_prem_rate') AS awl_prem_rate,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'awl_free_limit') AS awl_free_limit,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'awl_prem_amt') AS awl_prem_amt,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'gin_agency_web_insured_limits'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
