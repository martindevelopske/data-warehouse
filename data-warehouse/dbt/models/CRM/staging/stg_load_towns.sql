-- source: CRM.tq_crm.load_towns  topic: CRM_tq_crm_reference
SELECT DISTINCT
  JSONExtractString(if(op = 'd', before_data, after_data), 'towncode') AS towncode,
  JSONExtractString(if(op = 'd', before_data, after_data), 'country')  AS country,
  JSONExtractString(if(op = 'd', before_data, after_data), 'townname') AS townname,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'stscode')   AS stscode,
  JSONExtractString(if(op = 'd', before_data, after_data), 'statedescription') AS statedescription,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.CRM_tq_crm_reference
WHERE source_table = 'load_towns'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
