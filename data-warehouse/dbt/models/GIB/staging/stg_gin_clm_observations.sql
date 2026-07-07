-- source: GIB.tq_gis.gin_clm_observations  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'co_reg_clmt_code') AS co_reg_clmt_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'co_obsv_date') AS co_obsv_date,
  JSONExtractString(if(op = 'd', before_data, after_data), 'cs_observation') AS cs_observation,
  JSONExtractString(if(op = 'd', before_data, after_data), 'co_status') AS co_status,
  JSONExtractString(if(op = 'd', before_data, after_data), 'co_cmb_claim_no') AS co_cmb_claim_no,
  JSONExtractString(if(op = 'd', before_data, after_data), 'co_observation') AS co_observation,
  JSONExtractString(if(op = 'd', before_data, after_data), 'co_action_by') AS co_action_by,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'co_code')   AS co_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'co_ggt_trans_no') AS co_ggt_trans_no,
  JSONExtractString(if(op = 'd', before_data, after_data), 'co_remnd_date') AS co_remnd_date,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'co_ucla_code') AS co_ucla_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'co_ucls_code') AS co_ucls_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'co_prepared_by') AS co_prepared_by,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'co_peril_code') AS co_peril_code,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'gin_clm_observations'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
