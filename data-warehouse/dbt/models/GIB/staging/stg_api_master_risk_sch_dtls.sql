-- source: GIB.tq_gis.api_master_risk_sch_dtls  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'mrd_code')  AS mrd_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'mrd_table_name') AS mrd_table_name,
  JSONExtractString(if(op = 'd', before_data, after_data), 'mrd_table_seq') AS mrd_table_seq,
  JSONExtractString(if(op = 'd', before_data, after_data), 'mrd_table_prefix') AS mrd_table_prefix,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'mrd_ipu_id') AS mrd_ipu_id,
  JSONExtractString(if(op = 'd', before_data, after_data), 'mrd_column_names') AS mrd_column_names,
  JSONExtractString(if(op = 'd', before_data, after_data), 'mrd_column_values') AS mrd_column_values,
  JSONExtractString(if(op = 'd', before_data, after_data), 'mrd_status') AS mrd_status,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'mrd_batch_no') AS mrd_batch_no,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'api_master_risk_sch_dtls'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
