-- source: GIB.tq_gis.authorization_roles  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractString(if(op = 'd', before_data, after_data), 'arol_id')  AS arol_id,
  JSONExtractString(if(op = 'd', before_data, after_data), 'arol_name') AS arol_name,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'arol_debit_limit') AS arol_debit_limit,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'arol_credit_limit') AS arol_credit_limit,
  JSONExtractString(if(op = 'd', before_data, after_data), 'arol_appl') AS arol_appl,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'authorization_roles'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
