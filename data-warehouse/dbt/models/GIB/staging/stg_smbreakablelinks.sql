-- source: GIB.tq_gis.smbreakablelinks  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'lhsid')     AS lhsid,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'lhstype')   AS lhstype,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'rhsid')     AS rhsid,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'rhstype')   AS rhstype,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'association_id_') AS association_id_,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'smbreakablelinks'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
