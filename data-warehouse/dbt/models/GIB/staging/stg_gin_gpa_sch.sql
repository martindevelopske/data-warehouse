-- source: GIB.tq_gis.gin_gpa_sch  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'gpas_ipu_code') AS gpas_ipu_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'gpas_code') AS gpas_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'gpas_name_occupation') AS gpas_name_occupation,
  JSONExtractString(if(op = 'd', before_data, after_data), 'gpas_benefit1') AS gpas_benefit1,
  JSONExtractString(if(op = 'd', before_data, after_data), 'gpas_benefit2') AS gpas_benefit2,
  JSONExtractString(if(op = 'd', before_data, after_data), 'gpas_max_benefit') AS gpas_max_benefit,
  JSONExtractString(if(op = 'd', before_data, after_data), 'gpas_benefit_per_wk') AS gpas_benefit_per_wk,
  JSONExtractString(if(op = 'd', before_data, after_data), 'gpas_benefit_per_accident') AS gpas_benefit_per_accident,
  JSONExtractString(if(op = 'd', before_data, after_data), 'gpas_age') AS gpas_age,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'gpas_itemno') AS gpas_itemno,
  JSONExtractString(if(op = 'd', before_data, after_data), 'gpas_beneifit_artf_applia') AS gpas_beneifit_artf_applia,
  JSONExtractString(if(op = 'd', before_data, after_data), 'gpas_dismember') AS gpas_dismember,
  JSONExtractString(if(op = 'd', before_data, after_data), 'gpas_accid_death') AS gpas_accid_death,
  JSONExtractString(if(op = 'd', before_data, after_data), 'gpas_occupation') AS gpas_occupation,
  JSONExtractString(if(op = 'd', before_data, after_data), 'gpas_est_no') AS gpas_est_no,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'gpas_est_annual_earnings') AS gpas_est_annual_earnings,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'gpas_qr_code') AS gpas_qr_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'gpas_qsr_code') AS gpas_qsr_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'gpas_repart') AS gpas_repart,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'gpa_for_med') AS gpa_for_med,
  JSONExtractString(if(op = 'd', before_data, after_data), 'gpas_for_med') AS gpas_for_med,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'gin_gpa_sch'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
