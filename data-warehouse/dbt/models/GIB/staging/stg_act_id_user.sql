-- source: GIB.tq_gis.act_id_user  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractString(if(op = 'd', before_data, after_data), 'id_')      AS id_,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'rev_')      AS rev_,
  JSONExtractString(if(op = 'd', before_data, after_data), 'first_')   AS first_,
  JSONExtractString(if(op = 'd', before_data, after_data), 'last_')    AS last_,
  JSONExtractString(if(op = 'd', before_data, after_data), 'email_')   AS email_,
  JSONExtractString(if(op = 'd', before_data, after_data), 'pwd_')     AS pwd_,
  JSONExtractString(if(op = 'd', before_data, after_data), 'salt_')    AS salt_,
  JSONExtractString(if(op = 'd', before_data, after_data), 'lock_exp_time_') AS lock_exp_time_,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'attempts_') AS attempts_,
  JSONExtractString(if(op = 'd', before_data, after_data), 'picture_id_') AS picture_id_,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'act_id_user'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
