-- source: COP.tq_crm.user_roles  topic: COP_tq_crm_reference
SELECT DISTINCT
  if(JSONHas(if(op = 'd', before_data, after_data), 'UR_USR_ID'), JSONExtractString(if(op = 'd', before_data, after_data), 'UR_USR_ID'), JSONExtractString(if(op = 'd', before_data, after_data), 'ur_usr_id')) AS ur_usr_id,
  if(JSONHas(if(op = 'd', before_data, after_data), 'UR_ROL_ID'), JSONExtractString(if(op = 'd', before_data, after_data), 'UR_ROL_ID'), JSONExtractString(if(op = 'd', before_data, after_data), 'ur_rol_id')) AS ur_rol_id,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.COP_tq_crm_reference
WHERE lower(source_table) = 'user_roles'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
