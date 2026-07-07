-- source: GIB.tq_gis.gin_stock_float_dets  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'sfd_code')  AS sfd_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'sfd_ipu_code') AS sfd_ipu_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'sfd_limit_desc') AS sfd_limit_desc,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'sfd_limit_amt') AS sfd_limit_amt,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'sfd_itemno') AS sfd_itemno,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'sfd_qr_code') AS sfd_qr_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'sfd_qsr_code') AS sfd_qsr_code,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'gin_stock_float_dets'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
