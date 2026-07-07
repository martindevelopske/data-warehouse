-- source: GIB.tq_gis.tex_policy_transactions  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'tpt_id')    AS tpt_id,
  JSONExtractString(if(op = 'd', before_data, after_data), 'gtp_posted_status') AS gtp_posted_status,
  JSONExtractString(if(op = 'd', before_data, after_data), 'gtp_posted_time') AS gtp_posted_time,
  JSONExtractString(if(op = 'd', before_data, after_data), 'gtp_request_id') AS gtp_request_id,
  JSONExtractString(if(op = 'd', before_data, after_data), 'gtp_response') AS gtp_response,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'gtp_retry_counts') AS gtp_retry_counts,
  JSONExtractString(if(op = 'd', before_data, after_data), 'gtp_server_ref_no') AS gtp_server_ref_no,
  JSONExtractString(if(op = 'd', before_data, after_data), 'gtp_server_response') AS gtp_server_response,
  JSONExtractString(if(op = 'd', before_data, after_data), 'gtp_sticker_no') AS gtp_sticker_no,
  JSONExtractString(if(op = 'd', before_data, after_data), 'gtp_updated_time') AS gtp_updated_time,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'gtp_prp_code') AS gtp_prp_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'gtp_agn_code') AS gtp_agn_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'tpt_pol_id') AS tpt_pol_id,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'tex_policy_transactions'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
