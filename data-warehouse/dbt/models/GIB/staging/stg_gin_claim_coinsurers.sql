-- source: GIB.tq_gis.gin_claim_coinsurers  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'clco_agnt_agent_code') AS clco_agnt_agent_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'clco_agnt_sht_desc') AS clco_agnt_sht_desc,
  JSONExtractString(if(op = 'd', before_data, after_data), 'clco_gl_code') AS clco_gl_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'clco_lead') AS clco_lead,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'clco_perct') AS clco_perct,
  JSONExtractString(if(op = 'd', before_data, after_data), 'clco_cmb_claim_no') AS clco_cmb_claim_no,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'gin_claim_coinsurers'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
