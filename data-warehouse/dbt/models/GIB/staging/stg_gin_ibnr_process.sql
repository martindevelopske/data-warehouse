-- source: GIB.tq_gis.gin_ibnr_process  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'ibnr_code') AS ibnr_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'ibnr_batch_no') AS ibnr_batch_no,
  JSONExtractString(if(op = 'd', before_data, after_data), 'ibnr_type') AS ibnr_type,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'ibnr_provision_pct') AS ibnr_provision_pct,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'ibnr_cla_code') AS ibnr_cla_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'ibnr_scl_code') AS ibnr_scl_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'ibnr_from_dt') AS ibnr_from_dt,
  JSONExtractString(if(op = 'd', before_data, after_data), 'ibnr_to_dt') AS ibnr_to_dt,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'ibnr_bf_grs_os') AS ibnr_bf_grs_os,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'ibnr_bf_man_os') AS ibnr_bf_man_os,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'ibnr_bf_quota_os') AS ibnr_bf_quota_os,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'ibnr_bf_fstsup_os') AS ibnr_bf_fstsup_os,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'ibnr_bf_secsup_os') AS ibnr_bf_secsup_os,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'ibnr_bf_facre_os') AS ibnr_bf_facre_os,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'ibnr_bf_own_os') AS ibnr_bf_own_os,
  JSONExtractString(if(op = 'd', before_data, after_data), 'ibnr_done_by') AS ibnr_done_by,
  JSONExtractString(if(op = 'd', before_data, after_data), 'ibnr_done_date') AS ibnr_done_date,
  JSONExtractString(if(op = 'd', before_data, after_data), 'ibnr_auth_by') AS ibnr_auth_by,
  JSONExtractString(if(op = 'd', before_data, after_data), 'ibnr_auth_date') AS ibnr_auth_date,
  JSONExtractString(if(op = 'd', before_data, after_data), 'ibnr_authorized') AS ibnr_authorized,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'ibnr_brn_code') AS ibnr_brn_code,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'gin_ibnr_process'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
