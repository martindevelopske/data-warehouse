-- source: GIB.tq_gis.smmownerlinks  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'mownerid')  AS mownerid,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'mownertype') AS mownertype,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'mowneeid')  AS mowneeid,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'mowneetype') AS mowneetype,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'association_id_') AS association_id_,
  JSONExtractString(if(op = 'd', before_data, after_data), 'association_remarks_') AS association_remarks_,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'smmownerlinks'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
