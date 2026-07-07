-- source: GIB.tq_gis.smdependentlinks  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'dependentid') AS dependentid,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'dependenttype') AS dependenttype,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'dependeeid') AS dependeeid,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'dependeetype') AS dependeetype,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'association_id_') AS association_id_,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'smdependentlinks'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
