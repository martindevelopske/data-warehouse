-- source: GIB.tq_gis.comm_tmp_tpl  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractString(if(op = 'd', before_data, after_data), 'transaction_date') AS transaction_date,
  JSONExtractString(if(op = 'd', before_data, after_data), 'db_ref')   AS db_ref,
  JSONExtractString(if(op = 'd', before_data, after_data), 'cr_ref')   AS cr_ref,
  JSONExtractString(if(op = 'd', before_data, after_data), 'policy_no') AS policy_no,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'gross_commission') AS gross_commission,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'withholding_tax') AS withholding_tax,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'net_amount') AS net_amount,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'comm_tmp_tpl'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
