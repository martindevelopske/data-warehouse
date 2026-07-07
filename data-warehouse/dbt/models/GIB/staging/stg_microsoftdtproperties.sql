-- source: CRM.tq_crm.microsoftdtproperties  topic: CRM_tq_crm_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'id')        AS id,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'objectid')  AS objectid,
  JSONExtractString(if(op = 'd', before_data, after_data), 'property') AS property,
  JSONExtractString(if(op = 'd', before_data, after_data), 'value')    AS value,
  JSONExtractString(if(op = 'd', before_data, after_data), 'lvalue')   AS lvalue,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'version')   AS version,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.CRM_tq_crm_reference
WHERE source_table = 'microsoftdtproperties'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
