-- source: GIB.tq_gis.gin_web_pa_sch  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'wpas_code') AS wpas_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'wpas_ipu_code') AS wpas_ipu_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'wpas_benefit') AS wpas_benefit,
  JSONExtractString(if(op = 'd', before_data, after_data), 'wpas_event') AS wpas_event,
  JSONExtractString(if(op = 'd', before_data, after_data), 'wpas_amt') AS wpas_amt,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'wpas_item_no') AS wpas_item_no,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'wpas_qr_code') AS wpas_qr_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'wpas_qsr_code') AS wpas_qsr_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'wpas_coverage') AS wpas_coverage,
  JSONExtractString(if(op = 'd', before_data, after_data), 'wpas_liability_limit') AS wpas_liability_limit,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'wpas_premium') AS wpas_premium,
  JSONExtractString(if(op = 'd', before_data, after_data), 'wpas_pa_ttd') AS wpas_pa_ttd,
  JSONExtractString(if(op = 'd', before_data, after_data), 'wpas_pa_perm') AS wpas_pa_perm,
  JSONExtractString(if(op = 'd', before_data, after_data), 'wpas_pa_med') AS wpas_pa_med,
  JSONExtractString(if(op = 'd', before_data, after_data), 'wpas_dob') AS wpas_dob,
  JSONExtractString(if(op = 'd', before_data, after_data), 'wpas_grade') AS wpas_grade,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'gin_web_pa_sch'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
