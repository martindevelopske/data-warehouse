-- source: GIB.tq_gis.gin_log_mci_cancellations  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'mclgc_code') AS mclgc_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'mclgc_ipu_code') AS mclgc_ipu_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'mclgc_pol_batch_no') AS mclgc_pol_batch_no,
  JSONExtractString(if(op = 'd', before_data, after_data), 'mclgc_status') AS mclgc_status,
  JSONExtractString(if(op = 'd', before_data, after_data), 'mclgc_msg') AS mclgc_msg,
  JSONExtractString(if(op = 'd', before_data, after_data), 'mclgc_prepared_date') AS mclgc_prepared_date,
  JSONExtractString(if(op = 'd', before_data, after_data), 'mclgc_cancelled') AS mclgc_cancelled,
  JSONExtractString(if(op = 'd', before_data, after_data), 'mclgc_ucr_code') AS mclgc_ucr_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'mclgc_mci_code') AS mclgc_mci_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'mclgc_cancellation_code') AS mclgc_cancellation_code,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'gin_log_mci_cancellations'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
