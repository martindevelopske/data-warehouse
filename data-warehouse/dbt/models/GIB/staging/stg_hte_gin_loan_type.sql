-- source: GIB.tq_gis.hte_gin_loan_type  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'glt_code')  AS glt_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'glt_organization_code') AS glt_organization_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'rn_')       AS rn_,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'glt_version') AS glt_version,
  JSONExtractString(if(op = 'd', before_data, after_data), 'glt_description') AS glt_description,
  JSONExtractString(if(op = 'd', before_data, after_data), 'glt_sht_desc') AS glt_sht_desc,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'hte_gin_loan_type'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
