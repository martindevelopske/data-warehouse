-- source: GIB.tq_gis.gin_web_orders  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'ord_id')    AS ord_id,
  JSONExtractString(if(op = 'd', before_data, after_data), 'ord_email') AS ord_email,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'ord_amt')   AS ord_amt,
  JSONExtractString(if(op = 'd', before_data, after_data), 'ord_curr') AS ord_curr,
  JSONExtractString(if(op = 'd', before_data, after_data), 'ord_date') AS ord_date,
  JSONExtractString(if(op = 'd', before_data, after_data), 'ord_status') AS ord_status,
  JSONExtractString(if(op = 'd', before_data, after_data), 'ord_type') AS ord_type,
  JSONExtractString(if(op = 'd', before_data, after_data), 'ord_details') AS ord_details,
  JSONExtractString(if(op = 'd', before_data, after_data), 'ord_em')   AS ord_em,
  JSONExtractString(if(op = 'd', before_data, after_data), 'ord_ipay_ref') AS ord_ipay_ref,
  JSONExtractString(if(op = 'd', before_data, after_data), 'ord_wct_code') AS ord_wct_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'ord_transrefno') AS ord_transrefno,
  JSONExtractString(if(op = 'd', before_data, after_data), 'ord_polno') AS ord_polno,
  JSONExtractString(if(op = 'd', before_data, after_data), 'ord_polname') AS ord_polname,
  JSONExtractString(if(op = 'd', before_data, after_data), 'ord_barcode') AS ord_barcode,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'ord_agn_code') AS ord_agn_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'ord_clnt_code') AS ord_clnt_code,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'gin_web_orders'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
