-- source: GIB.tq_gis.gin_bpm_ticket_remarks  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'tcktr_code') AS tcktr_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'tcktr_remarks') AS tcktr_remarks,
  JSONExtractString(if(op = 'd', before_data, after_data), 'tcktr_by') AS tcktr_by,
  JSONExtractString(if(op = 'd', before_data, after_data), 'tcktr_date') AS tcktr_date,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'tcktr_tckt_code') AS tcktr_tckt_code,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'gin_bpm_ticket_remarks'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
