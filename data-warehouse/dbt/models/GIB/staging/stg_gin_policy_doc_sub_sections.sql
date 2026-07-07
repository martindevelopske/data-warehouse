-- source: GIB.tq_gis.gin_policy_doc_sub_sections  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'pdssec_dssec_code') AS pdssec_dssec_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'pdssec_dsec_code') AS pdssec_dsec_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'pdssec_pol_batch_no') AS pdssec_pol_batch_no,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'gin_policy_doc_sub_sections'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
