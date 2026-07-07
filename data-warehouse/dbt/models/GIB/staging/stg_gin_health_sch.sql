-- source: GIB.tq_gis.gin_health_sch  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'health_ipu_code') AS health_ipu_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'health_code') AS health_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'health_name_occupation') AS health_name_occupation,
  JSONExtractString(if(op = 'd', before_data, after_data), 'health_benefit1') AS health_benefit1,
  JSONExtractString(if(op = 'd', before_data, after_data), 'health_benefit2') AS health_benefit2,
  JSONExtractString(if(op = 'd', before_data, after_data), 'health_max_benefit') AS health_max_benefit,
  JSONExtractString(if(op = 'd', before_data, after_data), 'health_benefit_per_wk') AS health_benefit_per_wk,
  JSONExtractString(if(op = 'd', before_data, after_data), 'health_benfit_per_accnt') AS health_benfit_per_accnt,
  JSONExtractString(if(op = 'd', before_data, after_data), 'health_age') AS health_age,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'health_itemno') AS health_itemno,
  JSONExtractString(if(op = 'd', before_data, after_data), 'health_occupation') AS health_occupation,
  JSONExtractString(if(op = 'd', before_data, after_data), 'health_basis') AS health_basis,
  JSONExtractString(if(op = 'd', before_data, after_data), 'health_est_no') AS health_est_no,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'health_est_anual_earngs') AS health_est_anual_earngs,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'health_qr_code') AS health_qr_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'health_qsr_code') AS health_qsr_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'health_repart') AS health_repart,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'health_for_med') AS health_for_med,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'gin_health_sch'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
