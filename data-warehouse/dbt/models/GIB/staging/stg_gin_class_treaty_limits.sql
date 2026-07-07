-- source: GIB.tq_gis.gin_class_treaty_limits  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'ctl_code')  AS ctl_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'ctl_rei_code') AS ctl_rei_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'ctl_clt_code') AS ctl_clt_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'ctl_scl_code') AS ctl_scl_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'ctl_cede_rate') AS ctl_cede_rate,
  JSONExtractString(if(op = 'd', before_data, after_data), 'ctl_rate_type') AS ctl_rate_type,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'ctl_si_start_from') AS ctl_si_start_from,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'ctl_limit_amt') AS ctl_limit_amt,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'ctl_as_code') AS ctl_as_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'ctl_fi_cede_rate') AS ctl_fi_cede_rate,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'gin_class_treaty_limits'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
