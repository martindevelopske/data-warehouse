-- source: GIB.tq_gis.gin_workmen_comp_secc_sch  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'wcsc_code') AS wcsc_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'wcsc_ipu_code') AS wcsc_ipu_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'wcsc_covered') AS wcsc_covered,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'wcsc_qr_code') AS wcsc_qr_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'wcsc_qsr_code') AS wcsc_qsr_code,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'gin_workmen_comp_secc_sch'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
