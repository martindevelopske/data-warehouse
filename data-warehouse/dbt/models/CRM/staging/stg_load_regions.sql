-- source: CRM.tq_crm.load_regions  topic: CRM_tq_crm_reference
SELECT DISTINCT
  JSONExtractString(if(op = 'd', before_data, after_data), 'regioncode') AS regioncode,
  JSONExtractString(if(op = 'd', before_data, after_data), 'regionname') AS regionname,
  JSONExtractString(if(op = 'd', before_data, after_data), 'region_wef') AS region_wef,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.CRM_tq_crm_reference
WHERE source_table = 'load_regions'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
