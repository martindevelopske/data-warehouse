-- source: GIB.tq_gis.temp_etims_data  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractString(if(op = 'd', before_data, after_data), 'gtk_date') AS gtk_date,
  JSONExtractString(if(op = 'd', before_data, after_data), 'pr_drcr_no') AS pr_drcr_no,
  JSONExtractString(if(op = 'd', before_data, after_data), 'gkt_ref_no') AS gkt_ref_no,
  JSONExtractString(if(op = 'd', before_data, after_data), 'gkt_sale_url') AS gkt_sale_url,
  JSONExtractString(if(op = 'd', before_data, after_data), 'gtk_time') AS gtk_time,
  JSONExtractString(if(op = 'd', before_data, after_data), 'etims_invoice_number') AS etims_invoice_number,
  JSONExtractString(if(op = 'd', before_data, after_data), 'net_amount') AS net_amount,
  JSONExtractString(if(op = 'd', before_data, after_data), 'invoice_number') AS invoice_number,
  JSONExtractString(if(op = 'd', before_data, after_data), 'internal_data') AS internal_data,
  JSONExtractString(if(op = 'd', before_data, after_data), 'receipt_singnature') AS receipt_singnature,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'temp_etims_data'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
