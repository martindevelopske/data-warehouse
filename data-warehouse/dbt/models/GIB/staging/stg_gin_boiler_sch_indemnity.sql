-- source: GIB.tq_gis.gin_boiler_sch_indemnity  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'bsi_code')  AS bsi_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'bsi_ipu_code') AS bsi_ipu_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'bsi_indemnity_limit') AS bsi_indemnity_limit,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'bsi_qr_code') AS bsi_qr_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'bsi_qsr_code') AS bsi_qsr_code,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'gin_boiler_sch_indemnity'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
