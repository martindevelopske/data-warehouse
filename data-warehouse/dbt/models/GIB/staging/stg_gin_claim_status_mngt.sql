-- source: GIB.tq_gis.gin_claim_status_mngt  topic: GIB_tq_gis_medium
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'csm_code')  AS csm_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'csm_cmb_claim_no') AS csm_cmb_claim_no,
  JSONExtractString(if(op = 'd', before_data, after_data), 'csm_status') AS csm_status,
  JSONExtractString(if(op = 'd', before_data, after_data), 'csm_status_date') AS csm_status_date,
  JSONExtractString(if(op = 'd', before_data, after_data), 'csm_done_by') AS csm_done_by,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'csm_clmrev_ggt_trans_no') AS csm_clmrev_ggt_trans_no,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'csm_clmrev_code') AS csm_clmrev_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'csm_trans_type') AS csm_trans_type,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_medium
WHERE source_table = 'gin_claim_status_mngt'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
