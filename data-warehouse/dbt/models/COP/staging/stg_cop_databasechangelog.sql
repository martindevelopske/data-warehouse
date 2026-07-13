-- source: COP.tq_crm.databasechangelog  topic: COP_tq_crm_low
SELECT DISTINCT
  if(JSONHas(if(op = 'd', before_data, after_data), 'ID'), JSONExtractString(if(op = 'd', before_data, after_data), 'ID'), JSONExtractString(if(op = 'd', before_data, after_data), 'id')) AS id,
  if(JSONHas(if(op = 'd', before_data, after_data), 'AUTHOR'), JSONExtractString(if(op = 'd', before_data, after_data), 'AUTHOR'), JSONExtractString(if(op = 'd', before_data, after_data), 'author')) AS author,
  if(JSONHas(if(op = 'd', before_data, after_data), 'FILENAME'), JSONExtractString(if(op = 'd', before_data, after_data), 'FILENAME'), JSONExtractString(if(op = 'd', before_data, after_data), 'filename')) AS filename,
  if(JSONHas(if(op = 'd', before_data, after_data), 'DATEEXECUTED'), JSONExtractString(if(op = 'd', before_data, after_data), 'DATEEXECUTED'), JSONExtractString(if(op = 'd', before_data, after_data), 'dateexecuted')) AS dateexecuted,
  if(JSONHas(if(op = 'd', before_data, after_data), 'ORDEREXECUTED'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'ORDEREXECUTED'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'orderexecuted')) AS orderexecuted,
  if(JSONHas(if(op = 'd', before_data, after_data), 'EXECTYPE'), JSONExtractString(if(op = 'd', before_data, after_data), 'EXECTYPE'), JSONExtractString(if(op = 'd', before_data, after_data), 'exectype')) AS exectype,
  if(JSONHas(if(op = 'd', before_data, after_data), 'MD5SUM'), JSONExtractString(if(op = 'd', before_data, after_data), 'MD5SUM'), JSONExtractString(if(op = 'd', before_data, after_data), 'md5sum')) AS md5sum,
  if(JSONHas(if(op = 'd', before_data, after_data), 'DESCRIPTION'), JSONExtractString(if(op = 'd', before_data, after_data), 'DESCRIPTION'), JSONExtractString(if(op = 'd', before_data, after_data), 'description')) AS description,
  if(JSONHas(if(op = 'd', before_data, after_data), 'COMMENTS'), JSONExtractString(if(op = 'd', before_data, after_data), 'COMMENTS'), JSONExtractString(if(op = 'd', before_data, after_data), 'comments')) AS comments,
  if(JSONHas(if(op = 'd', before_data, after_data), 'TAG'), JSONExtractString(if(op = 'd', before_data, after_data), 'TAG'), JSONExtractString(if(op = 'd', before_data, after_data), 'tag')) AS tag,
  if(JSONHas(if(op = 'd', before_data, after_data), 'LIQUIBASE'), JSONExtractString(if(op = 'd', before_data, after_data), 'LIQUIBASE'), JSONExtractString(if(op = 'd', before_data, after_data), 'liquibase')) AS liquibase,
  if(JSONHas(if(op = 'd', before_data, after_data), 'CONTEXTS'), JSONExtractString(if(op = 'd', before_data, after_data), 'CONTEXTS'), JSONExtractString(if(op = 'd', before_data, after_data), 'contexts')) AS contexts,
  if(JSONHas(if(op = 'd', before_data, after_data), 'LABELS'), JSONExtractString(if(op = 'd', before_data, after_data), 'LABELS'), JSONExtractString(if(op = 'd', before_data, after_data), 'labels')) AS labels,
  if(JSONHas(if(op = 'd', before_data, after_data), 'DEPLOYMENT_ID'), JSONExtractString(if(op = 'd', before_data, after_data), 'DEPLOYMENT_ID'), JSONExtractString(if(op = 'd', before_data, after_data), 'deployment_id')) AS deployment_id,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.COP_tq_crm_low
WHERE lower(source_table) = 'databasechangelog'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
