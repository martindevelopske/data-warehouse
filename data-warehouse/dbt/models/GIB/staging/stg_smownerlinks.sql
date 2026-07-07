-- source: GIB.tq_gis.smownerlinks  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'ownerid')   AS ownerid,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'ownertype') AS ownertype,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'owneeid')   AS owneeid,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'owneetype') AS owneetype,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'association_id_') AS association_id_,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'smownerlinks'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
