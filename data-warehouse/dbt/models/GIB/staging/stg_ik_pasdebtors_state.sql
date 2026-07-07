-- source: GIB.tq_gis.ik_pasdebtors_state  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractString(if(op = 'd', before_data, after_data), 't')        AS t,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'cltcd')     AS cltcd,
  JSONExtractString(if(op = 'd', before_data, after_data), 'mtran_control_acc') AS mtran_control_acc,
  JSONExtractString(if(op = 'd', before_data, after_data), 'mtran_date') AS mtran_date,
  JSONExtractString(if(op = 'd', before_data, after_data), 'mtran_tran_type') AS mtran_tran_type,
  JSONExtractString(if(op = 'd', before_data, after_data), 'mtran_ref_no') AS mtran_ref_no,
  JSONExtractString(if(op = 'd', before_data, after_data), 'mtran_dc') AS mtran_dc,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'origamt')   AS origamt,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'tlevy')     AS tlevy,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'sduty')     AS sduty,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'extras')    AS extras,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'agtcom')    AS agtcom,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'whtax')     AS whtax,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'phf')       AS phf,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'origdue')   AS origdue,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'settled')   AS settled,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'cfbal')     AS cfbal,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'ik_pasdebtors_state'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
