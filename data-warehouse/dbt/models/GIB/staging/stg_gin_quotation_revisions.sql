-- source: GIB.tq_gis.gin_quotation_revisions  topic: GIB_tq_gis_low
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'quotr_code') AS quotr_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'quotr_quot_code') AS quotr_quot_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'quotr_quot_no') AS quotr_quot_no,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'quotr_revised_quot_code') AS quotr_revised_quot_code,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_low
WHERE source_table = 'gin_quotation_revisions'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
