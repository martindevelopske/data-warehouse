-- source: CRM.tq_crm.schema_version  topic: CRM_tq_crm_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'installed_rank') AS installed_rank,
  JSONExtractString(if(op = 'd', before_data, after_data), 'version')  AS version,
  JSONExtractString(if(op = 'd', before_data, after_data), 'description') AS description,
  JSONExtractString(if(op = 'd', before_data, after_data), 'type')     AS type,
  JSONExtractString(if(op = 'd', before_data, after_data), 'script')   AS script,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'checksum')  AS checksum,
  JSONExtractString(if(op = 'd', before_data, after_data), 'installed_by') AS installed_by,
  JSONExtractString(if(op = 'd', before_data, after_data), 'installed_on') AS installed_on,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'execution_time') AS execution_time,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'success')   AS success,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.CRM_tq_crm_reference
WHERE source_table = 'schema_version'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
