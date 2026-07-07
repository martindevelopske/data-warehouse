-- source: GIB.tq_gis.gin_mach_breakdown_excess  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'mbe_code')  AS mbe_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'mbe_pol_batch_no') AS mbe_pol_batch_no,
  JSONExtractString(if(op = 'd', before_data, after_data), 'mbe_excess_amt') AS mbe_excess_amt,
  JSONExtractString(if(op = 'd', before_data, after_data), 'mbe_indemnity_period') AS mbe_indemnity_period,
  JSONExtractString(if(op = 'd', before_data, after_data), 'mbe_time_excess') AS mbe_time_excess,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'mbe_qr_code') AS mbe_qr_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'mbe_qsr_code') AS mbe_qsr_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'mbe_ipu_code') AS mbe_ipu_code,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'gin_mach_breakdown_excess'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
