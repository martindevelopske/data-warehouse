-- source: GIB.tq_gis.gin_master_trans_error_log  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'mtranerr_code') AS mtranerr_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'mtranerr_cr_no') AS mtranerr_cr_no,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'mtranerr_dr_no') AS mtranerr_dr_no,
  JSONExtractString(if(op = 'd', before_data, after_data), 'mtranerr_date') AS mtranerr_date,
  JSONExtractString(if(op = 'd', before_data, after_data), 'mtranerr_errmsg') AS mtranerr_errmsg,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'gin_master_trans_error_log'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
