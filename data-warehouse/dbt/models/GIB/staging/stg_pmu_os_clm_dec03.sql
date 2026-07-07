-- source: GIB.tq_gis.pmu_os_clm_dec03  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractString(if(op = 'd', before_data, after_data), 'claimno')  AS claimno,
  JSONExtractString(if(op = 'd', before_data, after_data), 'policy')   AS policy,
  JSONExtractString(if(op = 'd', before_data, after_data), 'clientac') AS clientac,
  JSONExtractString(if(op = 'd', before_data, after_data), 'agency')   AS agency,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'grsos')     AS grsos,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'pmu_os_clm_dec03'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
