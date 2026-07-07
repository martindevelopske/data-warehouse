-- source: GIB.tq_gis.gin_policy_doc_sections  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'pdsec_dsec_code') AS pdsec_dsec_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'pdsec_dhd_code') AS pdsec_dhd_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'pdsec_pol_batch_no') AS pdsec_pol_batch_no,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'gin_policy_doc_sections'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
