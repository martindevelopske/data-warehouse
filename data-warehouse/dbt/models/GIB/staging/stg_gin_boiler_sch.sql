-- source: GIB.tq_gis.gin_boiler_sch  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'boil_code') AS boil_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'boil_ipu_code') AS boil_ipu_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'boil_item_no') AS boil_item_no,
  JSONExtractString(if(op = 'd', before_data, after_data), 'boil_machine_code') AS boil_machine_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'boil_description') AS boil_description,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'boil_year_manf') AS boil_year_manf,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'boil_sum_insured') AS boil_sum_insured,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'boil_indemnity_limit') AS boil_indemnity_limit,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'boil_qr_code') AS boil_qr_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'boil_qsr_code') AS boil_qsr_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'boil_deductible_pi') AS boil_deductible_pi,
  JSONExtractString(if(op = 'd', before_data, after_data), 'boil_deductible_yn') AS boil_deductible_yn,
  JSONExtractString(if(op = 'd', before_data, after_data), 'boil_deductible') AS boil_deductible,
  JSONExtractString(if(op = 'd', before_data, after_data), 'boil_section') AS boil_section,
  JSONExtractString(if(op = 'd', before_data, after_data), 'boil_type') AS boil_type,
  JSONExtractString(if(op = 'd', before_data, after_data), 'boil_status') AS boil_status,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'gin_boiler_sch'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
