-- source: GIB.tq_gis.gin_commissions_020223  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'comm_code') AS comm_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'comm_trnt_code') AS comm_trnt_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'comm_comm_rate') AS comm_comm_rate,
  JSONExtractString(if(op = 'd', before_data, after_data), 'comm_wef') AS comm_wef,
  JSONExtractString(if(op = 'd', before_data, after_data), 'comm_wet') AS comm_wet,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'comm_scl_code') AS comm_scl_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'comm_act_code') AS comm_act_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'comm_tl_lvl_code') AS comm_tl_lvl_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'comm_rate_desc') AS comm_rate_desc,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'comm_division_factor') AS comm_division_factor,
  JSONExtractString(if(op = 'd', before_data, after_data), 'comm_rate_type') AS comm_rate_type,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'comm_range_from') AS comm_range_from,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'comm_range_to') AS comm_range_to,
  JSONExtractString(if(op = 'd', before_data, after_data), 'comm_application_lvl') AS comm_application_lvl,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'comm_bind_code') AS comm_bind_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'comm_trans_code') AS comm_trans_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'comm_computed_on') AS comm_computed_on,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'gin_commissions_020223'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
