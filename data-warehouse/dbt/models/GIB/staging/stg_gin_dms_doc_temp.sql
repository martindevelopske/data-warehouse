-- source: GIB.tq_gis.gin_dms_doc_temp  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'ddt_code')  AS ddt_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'ddt_policy_no') AS ddt_policy_no,
  JSONExtractString(if(op = 'd', before_data, after_data), 'ddt_product_name') AS ddt_product_name,
  JSONExtractString(if(op = 'd', before_data, after_data), 'ddt_agent_name') AS ddt_agent_name,
  JSONExtractString(if(op = 'd', before_data, after_data), 'ddt_quote_no') AS ddt_quote_no,
  JSONExtractString(if(op = 'd', before_data, after_data), 'ddt_client_name') AS ddt_client_name,
  JSONExtractString(if(op = 'd', before_data, after_data), 'ddt_claim_no') AS ddt_claim_no,
  JSONExtractString(if(op = 'd', before_data, after_data), 'ddt_doc_id') AS ddt_doc_id,
  JSONExtractString(if(op = 'd', before_data, after_data), 'ddt_module') AS ddt_module,
  JSONExtractString(if(op = 'd', before_data, after_data), 'ddt_pol_ren_endorse_no') AS ddt_pol_ren_endorse_no,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'gin_dms_doc_temp'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
