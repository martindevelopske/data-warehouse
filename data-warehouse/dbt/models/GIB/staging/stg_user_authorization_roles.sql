-- source: GIB.tq_gis.user_authorization_roles  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractString(if(op = 'd', before_data, after_data), 'uar_usr_id') AS uar_usr_id,
  JSONExtractString(if(op = 'd', before_data, after_data), 'uar_arol_id') AS uar_arol_id,
  JSONExtractString(if(op = 'd', before_data, after_data), 'uar_cr_date') AS uar_cr_date,
  JSONExtractString(if(op = 'd', before_data, after_data), 'uar_arol_status') AS uar_arol_status,
  JSONExtractString(if(op = 'd', before_data, after_data), 'uar_rv_date') AS uar_rv_date,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'user_authorization_roles'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
