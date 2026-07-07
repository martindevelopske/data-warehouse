-- source: GIB.tq_gis.ik_pa_cfcno_list  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'cfcno')     AS cfcno,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'ik_pa_cfcno_list'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
