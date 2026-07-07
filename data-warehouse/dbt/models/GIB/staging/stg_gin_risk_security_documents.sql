-- source: GIB.tq_gis.gin_risk_security_documents  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'rsd_code')  AS rsd_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'rsd_sdc_code') AS rsd_sdc_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'rsd_ipu_code') AS rsd_ipu_code,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'gin_risk_security_documents'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
