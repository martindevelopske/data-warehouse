-- source: GIB.tq_gis.gin_kr_transferred_data_failed  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'gkt_code')  AS gkt_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'gkt_pr_code') AS gkt_pr_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'gkt_ref_no') AS gkt_ref_no,
  JSONExtractString(if(op = 'd', before_data, after_data), 'gkt_sale_url') AS gkt_sale_url,
  JSONExtractString(if(op = 'd', before_data, after_data), 'gtk_date') AS gtk_date,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'gkt_pol_batch_no') AS gkt_pol_batch_no,
  JSONExtractString(if(op = 'd', before_data, after_data), 'gkt_digitax_id') AS gkt_digitax_id,
  JSONExtractString(if(op = 'd', before_data, after_data), 'gkt_qr_code') AS gkt_qr_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'gkt_transferred') AS gkt_transferred,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'gkt_kra_ref_code') AS gkt_kra_ref_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'gtk_time') AS gtk_time,
  JSONExtractString(if(op = 'd', before_data, after_data), 'gkt_kra_receipt_ref') AS gkt_kra_receipt_ref,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'gin_kr_transferred_data_failed'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
