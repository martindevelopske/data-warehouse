-- source: GIB.tq_gis.api_endorsement  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'end_session_id') AS end_session_id,
  JSONExtractString(if(op = 'd', before_data, after_data), 'end_transtype') AS end_transtype,
  JSONExtractString(if(op = 'd', before_data, after_data), 'end_wef')  AS end_wef,
  JSONExtractString(if(op = 'd', before_data, after_data), 'end_wet')  AS end_wet,
  JSONExtractString(if(op = 'd', before_data, after_data), 'end_remarks') AS end_remarks,
  JSONExtractString(if(op = 'd', before_data, after_data), 'end_isreginal') AS end_isreginal,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'end_batch_no') AS end_batch_no,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'end_new_batch_no') AS end_new_batch_no,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'end_prp_code') AS end_prp_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'end_intro_code') AS end_intro_code,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'api_endorsement'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
