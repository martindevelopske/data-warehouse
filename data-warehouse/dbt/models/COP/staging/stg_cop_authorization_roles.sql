-- source: COP.tq_crm.authorization_roles  topic: COP_tq_crm_reference
SELECT DISTINCT
  if(JSONHas(if(op = 'd', before_data, after_data), 'AROL_ID'), JSONExtractString(if(op = 'd', before_data, after_data), 'AROL_ID'), JSONExtractString(if(op = 'd', before_data, after_data), 'arol_id')) AS arol_id,
  if(JSONHas(if(op = 'd', before_data, after_data), 'AROL_NAME'), JSONExtractString(if(op = 'd', before_data, after_data), 'AROL_NAME'), JSONExtractString(if(op = 'd', before_data, after_data), 'arol_name')) AS arol_name,
  if(JSONHas(if(op = 'd', before_data, after_data), 'AROL_DEBIT_LIMIT'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'AROL_DEBIT_LIMIT'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'arol_debit_limit')) AS arol_debit_limit,
  if(JSONHas(if(op = 'd', before_data, after_data), 'AROL_CREDIT_LIMIT'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'AROL_CREDIT_LIMIT'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'arol_credit_limit')) AS arol_credit_limit,
  if(JSONHas(if(op = 'd', before_data, after_data), 'AROL_APPL'), JSONExtractString(if(op = 'd', before_data, after_data), 'AROL_APPL'), JSONExtractString(if(op = 'd', before_data, after_data), 'arol_appl')) AS arol_appl,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.COP_tq_crm_reference
WHERE lower(source_table) = 'authorization_roles'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
