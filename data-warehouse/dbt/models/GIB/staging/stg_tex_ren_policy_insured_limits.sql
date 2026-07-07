-- source: GIB.tq_gis.tex_ren_policy_insured_limits  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'pil_code')  AS pil_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'pil_desc') AS pil_desc,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'pil_limit_amt') AS pil_limit_amt,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'pil_prem_amt') AS pil_prem_amt,
  JSONExtractString(if(op = 'd', before_data, after_data), 'pil_sect_sht_desc') AS pil_sect_sht_desc,
  JSONExtractString(if(op = 'd', before_data, after_data), 'pil_sect_type') AS pil_sect_type,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'pil_ipu_code') AS pil_ipu_code,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'tex_ren_policy_insured_limits'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
