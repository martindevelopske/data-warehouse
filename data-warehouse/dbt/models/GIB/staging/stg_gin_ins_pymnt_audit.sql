-- source: GIB.tq_gis.gin_ins_pymnt_audit  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'ipa_id')    AS ipa_id,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'ipa_mtran_no') AS ipa_mtran_no,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'ipa_other_mtran_no') AS ipa_other_mtran_no,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'ipa_comm_amnt') AS ipa_comm_amnt,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'ipa_whtx_amnt') AS ipa_whtx_amnt,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'ipa_ins_pymnt') AS ipa_ins_pymnt,
  JSONExtractString(if(op = 'd', before_data, after_data), 'ipa_posted_by') AS ipa_posted_by,
  JSONExtractString(if(op = 'd', before_data, after_data), 'ipa_cancld') AS ipa_cancld,
  JSONExtractString(if(op = 'd', before_data, after_data), 'ipa_cancld_by') AS ipa_cancld_by,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'ipa_client_code') AS ipa_client_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'ipa_post_date') AS ipa_post_date,
  JSONExtractString(if(op = 'd', before_data, after_data), 'ipa_canc_date') AS ipa_canc_date,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'gin_ins_pymnt_audit'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
