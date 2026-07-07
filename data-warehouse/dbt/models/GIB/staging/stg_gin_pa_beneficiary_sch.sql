-- source: GIB.tq_gis.gin_pa_beneficiary_sch  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'paben_code') AS paben_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'paben_ipu_code') AS paben_ipu_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'paben_beneficiary') AS paben_beneficiary,
  JSONExtractString(if(op = 'd', before_data, after_data), 'paben_addr') AS paben_addr,
  JSONExtractString(if(op = 'd', before_data, after_data), 'paben_dob') AS paben_dob,
  JSONExtractString(if(op = 'd', before_data, after_data), 'paben_ben_relation') AS paben_ben_relation,
  JSONExtractString(if(op = 'd', before_data, after_data), 'paben_persn_covrd') AS paben_persn_covrd,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'gin_pa_beneficiary_sch'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
