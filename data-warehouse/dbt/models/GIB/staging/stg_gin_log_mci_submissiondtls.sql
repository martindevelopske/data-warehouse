-- source: GIB.tq_gis.gin_log_mci_submissiondtls  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'mclgs_code') AS mclgs_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'mclgs_ipu_code') AS mclgs_ipu_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'mclgs_pol_batch_no') AS mclgs_pol_batch_no,
  JSONExtractString(if(op = 'd', before_data, after_data), 'mclgs_ucr_code') AS mclgs_ucr_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'mclgs_status') AS mclgs_status,
  JSONExtractString(if(op = 'd', before_data, after_data), 'mclgs_msg') AS mclgs_msg,
  JSONExtractString(if(op = 'd', before_data, after_data), 'mclgs_prepared_date') AS mclgs_prepared_date,
  JSONExtractString(if(op = 'd', before_data, after_data), 'mclgs_type') AS mclgs_type,
  JSONExtractString(if(op = 'd', before_data, after_data), 'mclgs_submited') AS mclgs_submited,
  JSONExtractString(if(op = 'd', before_data, after_data), 'mclgs_mci_number') AS mclgs_mci_number,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'gin_log_mci_submissiondtls'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
