-- source: GIB.tq_gis.gin_policy_transactions  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'gtp_code')  AS gtp_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'gtp_pol_batch_no') AS gtp_pol_batch_no,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'gtp_prp_code') AS gtp_prp_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'gtp_request_id') AS gtp_request_id,
  JSONExtractString(if(op = 'd', before_data, after_data), 'gtp_updated_time') AS gtp_updated_time,
  JSONExtractString(if(op = 'd', before_data, after_data), 'gtp_posted_time') AS gtp_posted_time,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'gtp_agn_code') AS gtp_agn_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'gtp_response') AS gtp_response,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'gtp_retry_counts') AS gtp_retry_counts,
  JSONExtractString(if(op = 'd', before_data, after_data), 'gtp_posted_status') AS gtp_posted_status,
  JSONExtractString(if(op = 'd', before_data, after_data), 'gtp_sticker_no') AS gtp_sticker_no,
  JSONExtractString(if(op = 'd', before_data, after_data), 'gtp_server_ref_no') AS gtp_server_ref_no,
  JSONExtractString(if(op = 'd', before_data, after_data), 'gtp_server_response') AS gtp_server_response,
  JSONExtractString(if(op = 'd', before_data, after_data), 'gtp_third_party_target_system') AS gtp_third_party_target_system,
  JSONExtractString(if(op = 'd', before_data, after_data), 'gtp_target_regulator') AS gtp_target_regulator,
  JSONExtractString(if(op = 'd', before_data, after_data), 'gtp_manually_posted') AS gtp_manually_posted,
  JSONExtractString(if(op = 'd', before_data, after_data), 'gtp_module') AS gtp_module,
  JSONExtractString(if(op = 'd', before_data, after_data), 'gtp_manually_posting_date') AS gtp_manually_posting_date,
  JSONExtractString(if(op = 'd', before_data, after_data), 'gtp_payload') AS gtp_payload,
  JSONExtractString(if(op = 'd', before_data, after_data), 'gtp_posting_level') AS gtp_posting_level,
  JSONExtractString(if(op = 'd', before_data, after_data), 'gtp_post_again') AS gtp_post_again,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'gtp_trans_no') AS gtp_trans_no,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'gtp_ipu_code') AS gtp_ipu_code,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'gin_policy_transactions'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
