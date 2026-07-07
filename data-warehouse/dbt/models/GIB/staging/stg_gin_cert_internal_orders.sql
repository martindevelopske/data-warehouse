-- source: GIB.tq_gis.gin_cert_internal_orders  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'cio_code')  AS cio_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'cio_agn_code') AS cio_agn_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'cio_brn_code') AS cio_brn_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'cio_ct_code') AS cio_ct_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'cio_scl_code') AS cio_scl_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'cio_prepared_by') AS cio_prepared_by,
  JSONExtractString(if(op = 'd', before_data, after_data), 'cio_prepared_date') AS cio_prepared_date,
  JSONExtractString(if(op = 'd', before_data, after_data), 'cio_authorized_by') AS cio_authorized_by,
  JSONExtractString(if(op = 'd', before_data, after_data), 'cio_authorized_date') AS cio_authorized_date,
  JSONExtractString(if(op = 'd', before_data, after_data), 'cio_status') AS cio_status,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'cio_cert_from') AS cio_cert_from,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'cio_cert_to') AS cio_cert_to,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'cio_cert_no') AS cio_cert_no,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'cio_source_agn_code') AS cio_source_agn_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'cio_cer_code') AS cio_cer_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'cio_alloc_user') AS cio_alloc_user,
  JSONExtractString(if(op = 'd', before_data, after_data), 'cio_alloc_date') AS cio_alloc_date,
  JSONExtractString(if(op = 'd', before_data, after_data), 'cio_remarks') AS cio_remarks,
  JSONExtractString(if(op = 'd', before_data, after_data), 'cio_authorized') AS cio_authorized,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'cio_qty')   AS cio_qty,
  JSONExtractString(if(op = 'd', before_data, after_data), 'cio_cert_id') AS cio_cert_id,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'gin_cert_internal_orders'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
