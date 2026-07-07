-- source: GIB.tq_gis.ik_check_debtor_alloc_cr  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractString(if(op = 'd', before_data, after_data), 'mtranno')  AS mtranno,
  JSONExtractString(if(op = 'd', before_data, after_data), 'ac')       AS ac,
  JSONExtractString(if(op = 'd', before_data, after_data), 'mtran_c_ac') AS mtran_c_ac,
  JSONExtractString(if(op = 'd', before_data, after_data), 'trandate') AS trandate,
  JSONExtractString(if(op = 'd', before_data, after_data), 'tob')      AS tob,
  JSONExtractString(if(op = 'd', before_data, after_data), 'ourref')   AS ourref,
  JSONExtractString(if(op = 'd', before_data, after_data), 'otherref') AS otherref,
  JSONExtractString(if(op = 'd', before_data, after_data), 'policy/claim') AS `policy/claim`,
  JSONExtractString(if(op = 'd', before_data, after_data), 'endno')    AS endno,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'origamt')   AS origamt,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'netamt')    AS netamt,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'settled')   AS settled,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'cfbal')     AS cfbal,
  JSONExtractString(if(op = 'd', before_data, after_data), 'mtran_narrations') AS mtran_narrations,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'ik_check_debtor_alloc_cr'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
