-- source: CRM.tq_crm.load_clnt_err  topic: CRM_tq_crm_reference
SELECT DISTINCT
  JSONExtractString(if(op = 'd', before_data, after_data), 'shortname') AS shortname,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'oldcode')   AS oldcode,
  JSONExtractString(if(op = 'd', before_data, after_data), 'err')      AS err,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.CRM_tq_crm_reference
WHERE source_table = 'load_clnt_err'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
