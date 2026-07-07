-- source: GIB.tq_gis.gin_git_clms_bookings  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'gcb_code')  AS gcb_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'gcb_origin_port') AS gcb_origin_port,
  JSONExtractString(if(op = 'd', before_data, after_data), 'gcb_dest_port') AS gcb_dest_port,
  JSONExtractString(if(op = 'd', before_data, after_data), 'gcb_escort') AS gcb_escort,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'gcb_escort_age') AS gcb_escort_age,
  JSONExtractString(if(op = 'd', before_data, after_data), 'gcb_escort_duty') AS gcb_escort_duty,
  JSONExtractString(if(op = 'd', before_data, after_data), 'gcb_esc_fid_pol_no') AS gcb_esc_fid_pol_no,
  JSONExtractString(if(op = 'd', before_data, after_data), 'gcb_insurance') AS gcb_insurance,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'gcb_tran_freq') AS gcb_tran_freq,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'gcb_max_carried') AS gcb_max_carried,
  JSONExtractString(if(op = 'd', before_data, after_data), 'gcb_cmb_claim_no') AS gcb_cmb_claim_no,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'gin_git_clms_bookings'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
