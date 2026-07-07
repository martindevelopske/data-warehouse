-- source: GIB.tq_gis.hte_gin_comments  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'cmnt_agn_code') AS cmnt_agn_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'cmnt_code') AS cmnt_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'cmnt_date') AS cmnt_date,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'cmnt_organization_code') AS cmnt_organization_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'cmnt_pol_batch_no') AS cmnt_pol_batch_no,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'cmnt_prp_code') AS cmnt_prp_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'cmnt_user_code') AS cmnt_user_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'cmnt_wef') AS cmnt_wef,
  JSONExtractString(if(op = 'd', before_data, after_data), 'cmnt_wet') AS cmnt_wet,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'rn_')       AS rn_,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'cmnt_service_provider_code') AS cmnt_service_provider_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'cmnt_version') AS cmnt_version,
  JSONExtractString(if(op = 'd', before_data, after_data), 'cmnt_alert_type') AS cmnt_alert_type,
  JSONExtractString(if(op = 'd', before_data, after_data), 'cmnt_assignee_type') AS cmnt_assignee_type,
  JSONExtractString(if(op = 'd', before_data, after_data), 'cmnt_by')  AS cmnt_by,
  JSONExtractString(if(op = 'd', before_data, after_data), 'cmnt_cmb_claim_no') AS cmnt_cmb_claim_no,
  JSONExtractString(if(op = 'd', before_data, after_data), 'cmnt_comment') AS cmnt_comment,
  JSONExtractString(if(op = 'd', before_data, after_data), 'cmnt_comment_type') AS cmnt_comment_type,
  JSONExtractString(if(op = 'd', before_data, after_data), 'cmnt_pol_policy_no') AS cmnt_pol_policy_no,
  JSONExtractString(if(op = 'd', before_data, after_data), 'cmnt_reason_edit') AS cmnt_reason_edit,
  JSONExtractString(if(op = 'd', before_data, after_data), 'cmnt_status') AS cmnt_status,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'hte_gin_comments'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
