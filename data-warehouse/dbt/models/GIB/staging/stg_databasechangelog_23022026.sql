-- source: GIB.tq_gis.databasechangelog_23022026  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractString(if(op = 'd', before_data, after_data), 'id')       AS id,
  JSONExtractString(if(op = 'd', before_data, after_data), 'author')   AS author,
  JSONExtractString(if(op = 'd', before_data, after_data), 'filename') AS filename,
  JSONExtractString(if(op = 'd', before_data, after_data), 'dateexecuted') AS dateexecuted,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'orderexecuted') AS orderexecuted,
  JSONExtractString(if(op = 'd', before_data, after_data), 'exectype') AS exectype,
  JSONExtractString(if(op = 'd', before_data, after_data), 'md5sum')   AS md5sum,
  JSONExtractString(if(op = 'd', before_data, after_data), 'description') AS description,
  JSONExtractString(if(op = 'd', before_data, after_data), 'comments') AS comments,
  JSONExtractString(if(op = 'd', before_data, after_data), 'tag')      AS tag,
  JSONExtractString(if(op = 'd', before_data, after_data), 'liquibase') AS liquibase,
  JSONExtractString(if(op = 'd', before_data, after_data), 'contexts') AS contexts,
  JSONExtractString(if(op = 'd', before_data, after_data), 'labels')   AS labels,
  JSONExtractString(if(op = 'd', before_data, after_data), 'deployment_id') AS deployment_id,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'databasechangelog_23022026'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
