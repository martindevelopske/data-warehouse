-- source: GIB.tq_gis.gin_claim_facre_cessions  topic: GIB_tq_gis_low
SELECT DISTINCT
  JSONExtractString(if(op = 'd', before_data, after_data), 'fcc_cmb_claim_no') AS fcc_cmb_claim_no,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'fcc_code')  AS fcc_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'fcc_agnt_agent_code') AS fcc_agnt_agent_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'fcc_ipu_code') AS fcc_ipu_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'fcc_agent_sht_desc') AS fcc_agent_sht_desc,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'fcc_rate')  AS fcc_rate,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'fcc_uwyr')  AS fcc_uwyr,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'fcc_amount') AS fcc_amount,
  JSONExtractString(if(op = 'd', before_data, after_data), 'fcc_rate_amt') AS fcc_rate_amt,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'fcc_fc_code') AS fcc_fc_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'fcc_facre_type') AS fcc_facre_type,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_low
WHERE source_table = 'gin_claim_facre_cessions'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
