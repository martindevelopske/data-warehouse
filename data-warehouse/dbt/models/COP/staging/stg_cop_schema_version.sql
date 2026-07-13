-- source: COP.tq_crm.schema_version  topic: COP_tq_crm_reference
SELECT DISTINCT
  if(JSONHas(if(op = 'd', before_data, after_data), 'INSTALLED_RANK'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'INSTALLED_RANK'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'installed_rank')) AS installed_rank,
  if(JSONHas(if(op = 'd', before_data, after_data), 'VERSION'), JSONExtractString(if(op = 'd', before_data, after_data), 'VERSION'), JSONExtractString(if(op = 'd', before_data, after_data), 'version')) AS version,
  if(JSONHas(if(op = 'd', before_data, after_data), 'DESCRIPTION'), JSONExtractString(if(op = 'd', before_data, after_data), 'DESCRIPTION'), JSONExtractString(if(op = 'd', before_data, after_data), 'description')) AS description,
  if(JSONHas(if(op = 'd', before_data, after_data), 'TYPE'), JSONExtractString(if(op = 'd', before_data, after_data), 'TYPE'), JSONExtractString(if(op = 'd', before_data, after_data), 'type')) AS type,
  if(JSONHas(if(op = 'd', before_data, after_data), 'SCRIPT'), JSONExtractString(if(op = 'd', before_data, after_data), 'SCRIPT'), JSONExtractString(if(op = 'd', before_data, after_data), 'script')) AS script,
  if(JSONHas(if(op = 'd', before_data, after_data), 'CHECKSUM'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'CHECKSUM'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'checksum')) AS checksum,
  if(JSONHas(if(op = 'd', before_data, after_data), 'INSTALLED_BY'), JSONExtractString(if(op = 'd', before_data, after_data), 'INSTALLED_BY'), JSONExtractString(if(op = 'd', before_data, after_data), 'installed_by')) AS installed_by,
  if(JSONHas(if(op = 'd', before_data, after_data), 'INSTALLED_ON'), JSONExtractString(if(op = 'd', before_data, after_data), 'INSTALLED_ON'), JSONExtractString(if(op = 'd', before_data, after_data), 'installed_on')) AS installed_on,
  if(JSONHas(if(op = 'd', before_data, after_data), 'EXECUTION_TIME'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'EXECUTION_TIME'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'execution_time')) AS execution_time,
  if(JSONHas(if(op = 'd', before_data, after_data), 'SUCCESS'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'SUCCESS'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'success')) AS success,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.COP_tq_crm_reference
WHERE lower(source_table) = 'schema_version'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
