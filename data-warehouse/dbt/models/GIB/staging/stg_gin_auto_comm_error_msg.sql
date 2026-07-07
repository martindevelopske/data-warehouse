-- source: GIB.tq_gis.gin_auto_comm_error_msg  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'acem_code') AS acem_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'acem_date') AS acem_date,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'acem_copdt_trans_no') AS acem_copdt_trans_no,
  JSONExtractString(if(op = 'd', before_data, after_data), 'acem_user') AS acem_user,
  JSONExtractString(if(op = 'd', before_data, after_data), 'acem_err_msg') AS acem_err_msg,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'gin_auto_comm_error_msg'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
