-- source: GIB.tq_gis.gin_agency_web_pol_response  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'awpr_code') AS awpr_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'awpr_awp_pol_batch_no') AS awpr_awp_pol_batch_no,
  JSONExtractString(if(op = 'd', before_data, after_data), 'awpr_response_desc') AS awpr_response_desc,
  JSONExtractString(if(op = 'd', before_data, after_data), 'awpr_response_msg') AS awpr_response_msg,
  JSONExtractString(if(op = 'd', before_data, after_data), 'awpr_response_errmsg') AS awpr_response_errmsg,
  JSONExtractString(if(op = 'd', before_data, after_data), 'awpr_response_code') AS awpr_response_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'awpr_response_status') AS awpr_response_status,
  JSONExtractString(if(op = 'd', before_data, after_data), 'awpr_created_date') AS awpr_created_date,
  JSONExtractString(if(op = 'd', before_data, after_data), 'awpr_request_desc') AS awpr_request_desc,
  JSONExtractString(if(op = 'd', before_data, after_data), 'awpr_request_msg') AS awpr_request_msg,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'gin_agency_web_pol_response'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
