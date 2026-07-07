-- source: GIB.tq_gis.gin_policy_doc_section_notes  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'pdsecn_dsecn_code') AS pdsecn_dsecn_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'pdsecn_dssec_code') AS pdsecn_dssec_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'pdsecn_pol_batch_no') AS pdsecn_pol_batch_no,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'gin_policy_doc_section_notes'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
