-- source: GIB.tq_gis.gin_excess_perils_map  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'ecm_code')  AS ecm_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'ecm_ssprm_code') AS ecm_ssprm_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'ecm_ssex_code') AS ecm_ssex_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'ecm_per_id') AS ecm_per_id,
  JSONExtractString(if(op = 'd', before_data, after_data), 'ecm_per_desc') AS ecm_per_desc,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'gin_excess_perils_map'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
