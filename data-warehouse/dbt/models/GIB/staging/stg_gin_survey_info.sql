-- source: GIB.tq_gis.gin_survey_info  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'srv_code')  AS srv_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'srv_date') AS srv_date,
  JSONExtractString(if(op = 'd', before_data, after_data), 'srv_entry_date') AS srv_entry_date,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'srv_surveyor_code') AS srv_surveyor_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'srv_rpt')  AS srv_rpt,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'srv_prp_code') AS srv_prp_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'srv_property') AS srv_property,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'srv_pol_batch_no') AS srv_pol_batch_no,
  JSONExtractString(if(op = 'd', before_data, after_data), 'srv_pol_policy_no') AS srv_pol_policy_no,
  JSONExtractString(if(op = 'd', before_data, after_data), 'srv_survey_value') AS srv_survey_value,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'srv_fee_pct') AS srv_fee_pct,
  JSONExtractString(if(op = 'd', before_data, after_data), 'srv_prepared_by') AS srv_prepared_by,
  JSONExtractString(if(op = 'd', before_data, after_data), 'srv_approved_by') AS srv_approved_by,
  JSONExtractString(if(op = 'd', before_data, after_data), 'srv_letter_memo') AS srv_letter_memo,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'gin_survey_info'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
