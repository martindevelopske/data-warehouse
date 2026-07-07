-- source: CRM.tq_crm.web_countries  topic: CRM_tq_crm_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'id')        AS id,
  JSONExtractString(if(op = 'd', before_data, after_data), 'iso')      AS iso,
  JSONExtractString(if(op = 'd', before_data, after_data), 'name')     AS name,
  JSONExtractString(if(op = 'd', before_data, after_data), 'nicename') AS nicename,
  JSONExtractString(if(op = 'd', before_data, after_data), 'iso3')     AS iso3,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'numcode')   AS numcode,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'phonecode') AS phonecode,
  JSONExtractString(if(op = 'd', before_data, after_data), 'schengen') AS schengen,
  JSONExtractString(if(op = 'd', before_data, after_data), 'fetched_from_aims') AS fetched_from_aims,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.CRM_tq_crm_reference
WHERE source_table = 'web_countries'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
