-- source: GIB.tq_gis.gin_xol_premium_payments  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'xpp_code')  AS xpp_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'xpp_xp_code') AS xpp_xp_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'xpp_payable_amt') AS xpp_payable_amt,
  JSONExtractString(if(op = 'd', before_data, after_data), 'xpp_date') AS xpp_date,
  JSONExtractString(if(op = 'd', before_data, after_data), 'xpp_prepared_by') AS xpp_prepared_by,
  JSONExtractString(if(op = 'd', before_data, after_data), 'xpp_prepared_date') AS xpp_prepared_date,
  JSONExtractString(if(op = 'd', before_data, after_data), 'xpp_authorized_by') AS xpp_authorized_by,
  JSONExtractString(if(op = 'd', before_data, after_data), 'xpp_authorized_date') AS xpp_authorized_date,
  JSONExtractString(if(op = 'd', before_data, after_data), 'xpp_authorized') AS xpp_authorized,
  JSONExtractString(if(op = 'd', before_data, after_data), 'xpp_drcr_no') AS xpp_drcr_no,
  JSONExtractString(if(op = 'd', before_data, after_data), 'xpp_due_date') AS xpp_due_date,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'gin_xol_premium_payments'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
