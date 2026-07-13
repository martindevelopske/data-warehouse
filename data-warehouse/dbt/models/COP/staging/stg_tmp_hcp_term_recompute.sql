-- source: COP.tq_crm.tmp_hcp_term_recompute  topic: COP_tq_crm_reference
SELECT DISTINCT
  if(JSONHas(if(op = 'd', before_data, after_data), 'POL_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'POL_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'pol_code')) AS pol_code,
  if(JSONHas(if(op = 'd', before_data, after_data), 'ENDR_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'ENDR_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'endr_code')) AS endr_code,
  if(JSONHas(if(op = 'd', before_data, after_data), 'POL_TERM'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'POL_TERM'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'pol_term')) AS pol_term,
  if(JSONHas(if(op = 'd', before_data, after_data), 'POL_EXTENDED_TERM'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'POL_EXTENDED_TERM'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'pol_extended_term')) AS pol_extended_term,
  if(JSONHas(if(op = 'd', before_data, after_data), 'ENDR_EXTENDED_TERM'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'ENDR_EXTENDED_TERM'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'endr_extended_term')) AS endr_extended_term,
  if(JSONHas(if(op = 'd', before_data, after_data), 'ENDR_TERM'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'ENDR_TERM'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'endr_term')) AS endr_term,
  if(JSONHas(if(op = 'd', before_data, after_data), 'NEW_TERM'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'NEW_TERM'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'new_term')) AS new_term,
  if(JSONHas(if(op = 'd', before_data, after_data), 'POL_MATURITY_DATE'), JSONExtractString(if(op = 'd', before_data, after_data), 'POL_MATURITY_DATE'), JSONExtractString(if(op = 'd', before_data, after_data), 'pol_maturity_date')) AS pol_maturity_date,
  if(JSONHas(if(op = 'd', before_data, after_data), 'ENDR_COVER_TO_DATE'), JSONExtractString(if(op = 'd', before_data, after_data), 'ENDR_COVER_TO_DATE'), JSONExtractString(if(op = 'd', before_data, after_data), 'endr_cover_to_date')) AS endr_cover_to_date,
  if(JSONHas(if(op = 'd', before_data, after_data), 'ENDR_MATURITY_DATE'), JSONExtractString(if(op = 'd', before_data, after_data), 'ENDR_MATURITY_DATE'), JSONExtractString(if(op = 'd', before_data, after_data), 'endr_maturity_date')) AS endr_maturity_date,
  if(JSONHas(if(op = 'd', before_data, after_data), 'NEW_MATURITY_DATE'), JSONExtractString(if(op = 'd', before_data, after_data), 'NEW_MATURITY_DATE'), JSONExtractString(if(op = 'd', before_data, after_data), 'new_maturity_date')) AS new_maturity_date,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.COP_tq_crm_reference
WHERE lower(source_table) = 'tmp_hcp_term_recompute'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
