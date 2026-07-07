-- source: GIB.tq_gis.gin_master_prd_mapping  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'mpm_code')  AS mpm_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'mpm_pol_batch_no') AS mpm_pol_batch_no,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'mpm_mtran_no') AS mpm_mtran_no,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'mpm_amount') AS mpm_amount,
  JSONExtractString(if(op = 'd', before_data, after_data), 'mpm_drcr') AS mpm_drcr,
  JSONExtractString(if(op = 'd', before_data, after_data), 'mpm_posting_date') AS mpm_posting_date,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'mpm_comm_amt') AS mpm_comm_amt,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'gin_master_prd_mapping'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
