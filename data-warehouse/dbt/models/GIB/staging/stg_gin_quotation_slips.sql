-- source: GIB.tq_gis.gin_quotation_slips  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'quos_code') AS quos_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'quos_no')  AS quos_no,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'quos_brn_code') AS quos_brn_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'quos_date') AS quos_date,
  JSONExtractString(if(op = 'd', before_data, after_data), 'quos_status') AS quos_status,
  JSONExtractString(if(op = 'd', before_data, after_data), 'quos_prepared_by') AS quos_prepared_by,
  JSONExtractString(if(op = 'd', before_data, after_data), 'quos_prepared_dt') AS quos_prepared_dt,
  JSONExtractString(if(op = 'd', before_data, after_data), 'quos_source') AS quos_source,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'quos_div_code') AS quos_div_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'quos_authorised_by') AS quos_authorised_by,
  JSONExtractString(if(op = 'd', before_data, after_data), 'quos_authorised_dt') AS quos_authorised_dt,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'quos_prp_code') AS quos_prp_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'quos_cur_symbol') AS quos_cur_symbol,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'quos_cur_code') AS quos_cur_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'quos_agnt_agent_code') AS quos_agnt_agent_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'quos_quo_code') AS quos_quo_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'quos_clnt_type') AS quos_clnt_type,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'quos_prs_code') AS quos_prs_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'quos_mktr_agn_code') AS quos_mktr_agn_code,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'gin_quotation_slips'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
