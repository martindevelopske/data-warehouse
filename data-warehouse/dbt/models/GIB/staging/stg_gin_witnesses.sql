-- source: GIB.tq_gis.gin_witnesses  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractString(if(op = 'd', before_data, after_data), 'wtn_cmb_claim_no') AS wtn_cmb_claim_no,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'wtn_code')  AS wtn_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'wtn_surname') AS wtn_surname,
  JSONExtractString(if(op = 'd', before_data, after_data), 'wtn_other_names') AS wtn_other_names,
  JSONExtractString(if(op = 'd', before_data, after_data), 'wtn_id_no') AS wtn_id_no,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'wtn_age')   AS wtn_age,
  JSONExtractString(if(op = 'd', before_data, after_data), 'wtn_occupation') AS wtn_occupation,
  JSONExtractString(if(op = 'd', before_data, after_data), 'wtn_phone') AS wtn_phone,
  JSONExtractString(if(op = 'd', before_data, after_data), 'wtn_address') AS wtn_address,
  JSONExtractString(if(op = 'd', before_data, after_data), 'wtn_town') AS wtn_town,
  JSONExtractString(if(op = 'd', before_data, after_data), 'wtn_statement') AS wtn_statement,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'gin_witnesses'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
