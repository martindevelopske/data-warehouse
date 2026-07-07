-- source: GIB.tq_gis.heri_cfc_map  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractString(if(op = 'd', before_data, after_data), 'cfc_pol')  AS cfc_pol,
  JSONExtractString(if(op = 'd', before_data, after_data), 'heri_pol') AS heri_pol,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'pol_prp_code') AS pol_prp_code,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'heri_cfc_map'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
