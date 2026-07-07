-- source: GIB.tq_gis.cfc_cashoff_trf  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractString(if(op = 'd', before_data, after_data), 'policyno') AS policyno,
  JSONExtractString(if(op = 'd', before_data, after_data), 'extpol')   AS extpol,
  JSONExtractString(if(op = 'd', before_data, after_data), 'receipt_date') AS receipt_date,
  JSONExtractString(if(op = 'd', before_data, after_data), 'receipt_no') AS receipt_no,
  JSONExtractString(if(op = 'd', before_data, after_data), 'jvcno')    AS jvcno,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'prem')      AS prem,
  JSONExtractString(if(op = 'd', before_data, after_data), 'rcpt_client') AS rcpt_client,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'lineno')    AS lineno,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'prm_code')  AS prm_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'prm_source') AS prm_source,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'cfc_cashoff_trf'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
