-- source: GIB.tq_gis.cfc_receipts_save  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'cfcno')     AS cfcno,
  JSONExtractString(if(op = 'd', before_data, after_data), 'policyno') AS policyno,
  JSONExtractString(if(op = 'd', before_data, after_data), 'freq')     AS freq,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'incept_month') AS incept_month,
  JSONExtractString(if(op = 'd', before_data, after_data), 'premcode') AS premcode,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'prem')      AS prem,
  JSONExtractString(if(op = 'd', before_data, after_data), 'trntype')  AS trntype,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'sno')       AS sno,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'cfc_receipts_save'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
