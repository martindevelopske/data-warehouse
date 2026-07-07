-- source: GIB.tq_gis.asset_deploy  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractString(if(op = 'd', before_data, after_data), 'as_dep_sno') AS as_dep_sno,
  JSONExtractString(if(op = 'd', before_data, after_data), 'as_dep_user_name') AS as_dep_user_name,
  JSONExtractString(if(op = 'd', before_data, after_data), 'as_dep_user_staffno') AS as_dep_user_staffno,
  JSONExtractString(if(op = 'd', before_data, after_data), 'as_dep_wef') AS as_dep_wef,
  JSONExtractString(if(op = 'd', before_data, after_data), 'as_dep_wet') AS as_dep_wet,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'asset_deploy'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
