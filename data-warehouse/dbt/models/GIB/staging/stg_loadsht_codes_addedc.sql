-- source: GIB.tq_gis.loadsht_codes_addedc  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractString(if(op = 'd', before_data, after_data), 'clnt_old_policy_no') AS clnt_old_policy_no,
  JSONExtractString(if(op = 'd', before_data, after_data), 'clnt_new_policy_no') AS clnt_new_policy_no,
  JSONExtractString(if(op = 'd', before_data, after_data), 'clnt_old_clnt_sht_de') AS clnt_old_clnt_sht_de,
  JSONExtractString(if(op = 'd', before_data, after_data), 'clnt_new_clnt_sht_de') AS clnt_new_clnt_sht_de,
  JSONExtractString(if(op = 'd', before_data, after_data), 'clnt_name_of_insured') AS clnt_name_of_insured,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'loadsht_codes_addedc'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
