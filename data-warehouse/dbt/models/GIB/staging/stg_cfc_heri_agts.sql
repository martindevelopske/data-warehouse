-- source: GIB.tq_gis.cfc_heri_agts  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractString(if(op = 'd', before_data, after_data), 'cfcagency') AS cfcagency,
  JSONExtractString(if(op = 'd', before_data, after_data), 'cfcagtname') AS cfcagtname,
  JSONExtractString(if(op = 'd', before_data, after_data), 'heriagtcd') AS heriagtcd,
  JSONExtractString(if(op = 'd', before_data, after_data), 'herisht_desc') AS herisht_desc,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'cfc_heri_agts'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
