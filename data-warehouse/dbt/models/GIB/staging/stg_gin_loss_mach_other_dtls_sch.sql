-- source: GIB.tq_gis.gin_loss_mach_other_dtls_sch  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'lmo_code')  AS lmo_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'lmo_ipu_code') AS lmo_ipu_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'lmo_sub_matter') AS lmo_sub_matter,
  JSONExtractString(if(op = 'd', before_data, after_data), 'lmo_si_amt') AS lmo_si_amt,
  JSONExtractString(if(op = 'd', before_data, after_data), 'lmo_time_excess') AS lmo_time_excess,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'lmo_qr_code') AS lmo_qr_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'lmo_qsr_code') AS lmo_qsr_code,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'gin_loss_mach_other_dtls_sch'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
