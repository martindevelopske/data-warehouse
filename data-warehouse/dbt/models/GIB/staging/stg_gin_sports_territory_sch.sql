-- source: GIB.tq_gis.gin_sports_territory_sch  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'spt_code')  AS spt_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'spt_ipu_pol_batch_no') AS spt_ipu_pol_batch_no,
  JSONExtractString(if(op = 'd', before_data, after_data), 'spt_territorial_limit') AS spt_territorial_limit,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'gin_sports_territory_sch'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
