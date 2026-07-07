-- source: GIB.tq_gis.gin_shield_sch  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'sch_code')  AS sch_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'sch_ipu_code') AS sch_ipu_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'sch_qr_code') AS sch_qr_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'sch_qsr_code') AS sch_qsr_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'sch_beneficiary_name') AS sch_beneficiary_name,
  JSONExtractString(if(op = 'd', before_data, after_data), 'sch_rel_to_insured') AS sch_rel_to_insured,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'gin_shield_sch'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
