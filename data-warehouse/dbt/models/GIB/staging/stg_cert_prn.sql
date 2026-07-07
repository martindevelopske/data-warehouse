-- source: GIB.tq_gis.cert_prn  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'cprn_insured') AS cprn_insured,
  JSONExtractString(if(op = 'd', before_data, after_data), 'cprn_pol_no') AS cprn_pol_no,
  JSONExtractString(if(op = 'd', before_data, after_data), 'cprn_cover_from') AS cprn_cover_from,
  JSONExtractString(if(op = 'd', before_data, after_data), 'cprn_cover_to') AS cprn_cover_to,
  JSONExtractString(if(op = 'd', before_data, after_data), 'cprn_time') AS cprn_time,
  JSONExtractString(if(op = 'd', before_data, after_data), 'cprn_reg_no') AS cprn_reg_no,
  JSONExtractString(if(op = 'd', before_data, after_data), 'cprn_issued_by') AS cprn_issued_by,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'cert_prn'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
