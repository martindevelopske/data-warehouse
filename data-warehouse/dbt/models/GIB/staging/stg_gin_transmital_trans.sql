-- source: GIB.tq_gis.gin_transmital_trans  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'tt_code')   AS tt_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'tt_gui_id') AS tt_gui_id,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'tt_pol_batch_no') AS tt_pol_batch_no,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'tt_amount') AS tt_amount,
  JSONExtractString(if(op = 'd', before_data, after_data), 'tt_gen_date') AS tt_gen_date,
  JSONExtractString(if(op = 'd', before_data, after_data), 'tt_gen_by') AS tt_gen_by,
  JSONExtractString(if(op = 'd', before_data, after_data), 'tt_posted') AS tt_posted,
  JSONExtractString(if(op = 'd', before_data, after_data), 'tt_authorised') AS tt_authorised,
  JSONExtractString(if(op = 'd', before_data, after_data), 'tt_auth_by') AS tt_auth_by,
  JSONExtractString(if(op = 'd', before_data, after_data), 'tt_auth_date') AS tt_auth_date,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'tt_mtran_no') AS tt_mtran_no,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'gin_transmital_trans'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
