-- source: GIB.tq_gis.pmu_pdts  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractString(if(op = 'd', before_data, after_data), 'country')  AS country,
  JSONExtractString(if(op = 'd', before_data, after_data), 'pdt')      AS pdt,
  JSONExtractString(if(op = 'd', before_data, after_data), 'name')     AS name,
  JSONExtractString(if(op = 'd', before_data, after_data), 'gispg')    AS gispg,
  JSONExtractString(if(op = 'd', before_data, after_data), 'gispdt')   AS gispdt,
  JSONExtractString(if(op = 'd', before_data, after_data), 'gispgname') AS gispgname,
  JSONExtractString(if(op = 'd', before_data, after_data), 'gispdtname') AS gispdtname,
  JSONExtractString(if(op = 'd', before_data, after_data), 'giscl')    AS giscl,
  JSONExtractString(if(op = 'd', before_data, after_data), 'gisclname') AS gisclname,
  JSONExtractString(if(op = 'd', before_data, after_data), 'gisscl')   AS gisscl,
  JSONExtractString(if(op = 'd', before_data, after_data), 'gissclname') AS gissclname,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'pmu_pdts'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
