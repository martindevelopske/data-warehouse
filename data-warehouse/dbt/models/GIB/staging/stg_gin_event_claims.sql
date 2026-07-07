-- source: GIB.tq_gis.gin_event_claims  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'evnt_clm_code') AS evnt_clm_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'evnt_clm_cmb_claim_no') AS evnt_clm_cmb_claim_no,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'evnt_clm_eve_code') AS evnt_clm_eve_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'evnt_clm_authorized') AS evnt_clm_authorized,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'evnt_clm_authorized_by') AS evnt_clm_authorized_by,
  JSONExtractString(if(op = 'd', before_data, after_data), 'evnt_clm_authorized_date') AS evnt_clm_authorized_date,
  JSONExtractString(if(op = 'd', before_data, after_data), 'evnt_clm_action') AS evnt_clm_action,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'gin_event_claims'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
