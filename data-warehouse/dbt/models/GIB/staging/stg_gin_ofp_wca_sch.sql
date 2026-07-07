-- source: GIB.tq_gis.gin_ofp_wca_sch  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'ows_code')  AS ows_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'ows_ipu_code') AS ows_ipu_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'ows_si_amt') AS ows_si_amt,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'ows_qr_code') AS ows_qr_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'ows_qsr_code') AS ows_qsr_code,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'gin_ofp_wca_sch'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
