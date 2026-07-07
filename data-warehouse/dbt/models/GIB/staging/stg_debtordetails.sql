-- source: GIB.tq_gis.debtordetails  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractString(if(op = 'd', before_data, after_data), 'branch')   AS branch,
  JSONExtractString(if(op = 'd', before_data, after_data), 'drcr_no')  AS drcr_no,
  JSONExtractString(if(op = 'd', before_data, after_data), 'trans_date') AS trans_date,
  JSONExtractString(if(op = 'd', before_data, after_data), 'account_no') AS account_no,
  JSONExtractString(if(op = 'd', before_data, after_data), 'intermediary') AS intermediary,
  JSONExtractString(if(op = 'd', before_data, after_data), 'policy_no') AS policy_no,
  JSONExtractString(if(op = 'd', before_data, after_data), 'insured')  AS insured,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'gross_prem') AS gross_prem,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'net_premium') AS net_premium,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'settlement') AS settlement,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'grossbalance') AS grossbalance,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'debtordetails'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
