-- source: GIB.tq_gis.gin_git_prev_clm  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'gpc_code')  AS gpc_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'gpc_year')  AS gpc_year,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'gpc_no_veh') AS gpc_no_veh,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'gpc_no_clms') AS gpc_no_clms,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'gpc_fire_clm_cost') AS gpc_fire_clm_cost,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'gpc_acc_dmg_cost') AS gpc_acc_dmg_cost,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'gpc_theft_clm_cost') AS gpc_theft_clm_cost,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'gpc_os_fire_clm') AS gpc_os_fire_clm,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'gpc_os_acc_clm') AS gpc_os_acc_clm,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'gpc_os_theft') AS gpc_os_theft,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'gpc_git_code') AS gpc_git_code,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'gin_git_prev_clm'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
