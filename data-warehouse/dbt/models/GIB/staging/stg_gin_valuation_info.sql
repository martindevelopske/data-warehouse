-- source: GIB.tq_gis.gin_valuation_info  topic: GIB_tq_gis_low
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'vlt_code')  AS vlt_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'vlt_request_date') AS vlt_request_date,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'vlt_valuers_code') AS vlt_valuers_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'vlt_rpt')  AS vlt_rpt,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'vlt_prp_code') AS vlt_prp_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'vlt_property') AS vlt_property,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'vlt_pol_batch_no') AS vlt_pol_batch_no,
  JSONExtractString(if(op = 'd', before_data, after_data), 'vlt_pol_policy_no') AS vlt_pol_policy_no,
  JSONExtractString(if(op = 'd', before_data, after_data), 'vlt_survey_value') AS vlt_survey_value,
  JSONExtractString(if(op = 'd', before_data, after_data), 'vlt_entry_date') AS vlt_entry_date,
  JSONExtractString(if(op = 'd', before_data, after_data), 'vlt_approved') AS vlt_approved,
  JSONExtractString(if(op = 'd', before_data, after_data), 'vlt_approved_dt') AS vlt_approved_dt,
  JSONExtractString(if(op = 'd', before_data, after_data), 'vlt_approved_by') AS vlt_approved_by,
  JSONExtractString(if(op = 'd', before_data, after_data), 'vlt_prepared_by') AS vlt_prepared_by,
  JSONExtractString(if(op = 'd', before_data, after_data), 'vlt_letter_memo') AS vlt_letter_memo,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'vlt_quot_code') AS vlt_quot_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'vlt_quot_no') AS vlt_quot_no,
  JSONExtractString(if(op = 'd', before_data, after_data), 'vlt_module_lvl') AS vlt_module_lvl,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_low
WHERE source_table = 'gin_valuation_info'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
