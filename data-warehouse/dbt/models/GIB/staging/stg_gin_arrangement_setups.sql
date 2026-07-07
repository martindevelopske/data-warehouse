-- source: GIB.tq_gis.gin_arrangement_setups  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'as_code')   AS as_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'as_retention_limit') AS as_retention_limit,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'as_uwyr')   AS as_uwyr,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'as_ta_code') AS as_ta_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'as_status') AS as_status,
  JSONExtractString(if(op = 'd', before_data, after_data), 'as_statua_by') AS as_statua_by,
  JSONExtractString(if(op = 'd', before_data, after_data), 'as_status_date') AS as_status_date,
  JSONExtractString(if(op = 'd', before_data, after_data), 'as_done_by') AS as_done_by,
  JSONExtractString(if(op = 'd', before_data, after_data), 'as_date_done') AS as_date_done,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'as_fac_oblig_limit') AS as_fac_oblig_limit,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'as_agn_code') AS as_agn_code,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'gin_arrangement_setups'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
