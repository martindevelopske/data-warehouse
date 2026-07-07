-- source: GIB.tq_gis.gin_mci_dtls_log  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'gmdl_code') AS gmdl_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'gmdl_ucr_code') AS gmdl_ucr_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'gmdl_mci_code') AS gmdl_mci_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'gmdl_ipu_code') AS gmdl_ipu_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'gmsl_status') AS gmsl_status,
  JSONExtractString(if(op = 'd', before_data, after_data), 'gmsl_remarks') AS gmsl_remarks,
  JSONExtractString(if(op = 'd', before_data, after_data), 'gmsl_status_date') AS gmsl_status_date,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'gin_mci_dtls_log'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
