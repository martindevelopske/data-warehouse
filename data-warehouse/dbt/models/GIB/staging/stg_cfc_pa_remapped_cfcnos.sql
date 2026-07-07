-- source: GIB.tq_gis.cfc_pa_remapped_cfcnos  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractString(if(op = 'd', before_data, after_data), 'cfcno')    AS cfcno,
  JSONExtractString(if(op = 'd', before_data, after_data), 'policyno_bad') AS policyno_bad,
  JSONExtractString(if(op = 'd', before_data, after_data), 'policyno_now') AS policyno_now,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'cfc_pa_remapped_cfcnos'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
