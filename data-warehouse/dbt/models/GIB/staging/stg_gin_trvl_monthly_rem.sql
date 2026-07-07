-- source: GIB.tq_gis.gin_trvl_monthly_rem  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'rem_trans_no') AS rem_trans_no,
  JSONExtractString(if(op = 'd', before_data, after_data), 'rem_date_from') AS rem_date_from,
  JSONExtractString(if(op = 'd', before_data, after_data), 'rem_date_to') AS rem_date_to,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'rem_month') AS rem_month,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'rem_year')  AS rem_year,
  JSONExtractString(if(op = 'd', before_data, after_data), 'rem_processed_by') AS rem_processed_by,
  JSONExtractString(if(op = 'd', before_data, after_data), 'rem_chq_no') AS rem_chq_no,
  JSONExtractString(if(op = 'd', before_data, after_data), 'rem_chq_date') AS rem_chq_date,
  JSONExtractString(if(op = 'd', before_data, after_data), 'rem_rq_date') AS rem_rq_date,
  JSONExtractString(if(op = 'd', before_data, after_data), 'rem_rq_by') AS rem_rq_by,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'rem_amount_paid') AS rem_amount_paid,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'rem_vat')   AS rem_vat,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'rem_cur_code') AS rem_cur_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'rem_processed') AS rem_processed,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'rem_cur_rate') AS rem_cur_rate,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'rem_agn_code') AS rem_agn_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'rem_agn_sht_desc') AS rem_agn_sht_desc,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'gin_trvl_monthly_rem'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
