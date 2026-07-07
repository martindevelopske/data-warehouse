-- source: GIB.tq_gis.gin_invite_token_tbl  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'invite_tk_id') AS invite_tk_id,
  JSONExtractString(if(op = 'd', before_data, after_data), 'invite_tk_key') AS invite_tk_key,
  JSONExtractString(if(op = 'd', before_data, after_data), 'invite_tk_email') AS invite_tk_email,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'invite_tk_orderid') AS invite_tk_orderid,
  JSONExtractString(if(op = 'd', before_data, after_data), 'invite_tk_invs') AS invite_tk_invs,
  JSONExtractString(if(op = 'd', before_data, after_data), 'invite_tk_tstamp') AS invite_tk_tstamp,
  JSONExtractString(if(op = 'd', before_data, after_data), 'invite_tk_status') AS invite_tk_status,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'gin_invite_token_tbl'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
