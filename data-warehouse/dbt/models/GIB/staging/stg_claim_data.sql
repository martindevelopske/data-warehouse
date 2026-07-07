-- source: GIB.tq_gis.claim_data  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'cl_ggt_trans_no') AS cl_ggt_trans_no,
  JSONExtractString(if(op = 'd', before_data, after_data), 'cl_create_date') AS cl_create_date,
  JSONExtractString(if(op = 'd', before_data, after_data), 'cl_file_reference') AS cl_file_reference,
  JSONExtractString(if(op = 'd', before_data, after_data), 'cl_tran_ref_date') AS cl_tran_ref_date,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'claim_data'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
