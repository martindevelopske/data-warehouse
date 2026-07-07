-- source: GIB.tq_gis.pa_policies_cleanup  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'tbcode')    AS tbcode,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'fmscnt')    AS fmscnt,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'giscnt')    AS giscnt,
  JSONExtractString(if(op = 'd', before_data, after_data), 'receiptno') AS receiptno,
  JSONExtractString(if(op = 'd', before_data, after_data), 'oldpolicy') AS oldpolicy,
  JSONExtractString(if(op = 'd', before_data, after_data), 'policyno') AS policyno,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'rcptamount') AS rcptamount,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'pa_policies_cleanup'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
