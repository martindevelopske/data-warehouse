-- source: GIB.tq_gis.tex_risk_sections  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'rs_code')   AS rs_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'rs_desc')  AS rs_desc,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'rs_limit_amt') AS rs_limit_amt,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'rs_prem_amt') AS rs_prem_amt,
  JSONExtractString(if(op = 'd', before_data, after_data), 'rs_sect_sht_desc') AS rs_sect_sht_desc,
  JSONExtractString(if(op = 'd', before_data, after_data), 'rs_sect_type') AS rs_sect_type,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'tip_risk_code') AS tip_risk_code,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'tex_risk_sections'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
