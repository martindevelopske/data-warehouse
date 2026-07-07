-- source: GIB.tq_gis.gin_cert_type_prices  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'ctp_code')  AS ctp_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'ctp_ct_code') AS ctp_ct_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'ctp_sht_desc') AS ctp_sht_desc,
  JSONExtractString(if(op = 'd', before_data, after_data), 'ctp_desc') AS ctp_desc,
  JSONExtractString(if(op = 'd', before_data, after_data), 'ctp_prepared_by') AS ctp_prepared_by,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'ctp_amount') AS ctp_amount,
  JSONExtractString(if(op = 'd', before_data, after_data), 'ctp_wef')  AS ctp_wef,
  JSONExtractString(if(op = 'd', before_data, after_data), 'ctp_wet')  AS ctp_wet,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'gin_cert_type_prices'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
