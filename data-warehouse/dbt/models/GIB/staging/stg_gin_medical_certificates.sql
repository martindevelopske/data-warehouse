-- source: GIB.tq_gis.gin_medical_certificates  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'mce_code')  AS mce_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'mce_gpb_code') AS mce_gpb_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'mce_patient_name') AS mce_patient_name,
  JSONExtractString(if(op = 'd', before_data, after_data), 'mce_injuries') AS mce_injuries,
  JSONExtractString(if(op = 'd', before_data, after_data), 'mce_consultation_dt') AS mce_consultation_dt,
  JSONExtractString(if(op = 'd', before_data, after_data), 'mce_tot_disabld_wet') AS mce_tot_disabld_wet,
  JSONExtractString(if(op = 'd', before_data, after_data), 'mce_tot_disabld_wef') AS mce_tot_disabld_wef,
  JSONExtractString(if(op = 'd', before_data, after_data), 'mce_part_disabld_wef') AS mce_part_disabld_wef,
  JSONExtractString(if(op = 'd', before_data, after_data), 'mce_part_disabld_wet') AS mce_part_disabld_wet,
  JSONExtractString(if(op = 'd', before_data, after_data), 'mce_permanent_disabld') AS mce_permanent_disabld,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'mce_injury_pct') AS mce_injury_pct,
  JSONExtractString(if(op = 'd', before_data, after_data), 'mce_phy_defects') AS mce_phy_defects,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'mce_aggravate_pct') AS mce_aggravate_pct,
  JSONExtractString(if(op = 'd', before_data, after_data), 'mce_doc_name') AS mce_doc_name,
  JSONExtractString(if(op = 'd', before_data, after_data), 'mce_qualifications') AS mce_qualifications,
  JSONExtractString(if(op = 'd', before_data, after_data), 'mce_doc_addrs') AS mce_doc_addrs,
  JSONExtractString(if(op = 'd', before_data, after_data), 'mce_date') AS mce_date,
  JSONExtractString(if(op = 'd', before_data, after_data), 'mce_previous_injuries') AS mce_previous_injuries,
  JSONExtractString(if(op = 'd', before_data, after_data), 'mce_injury_causes') AS mce_injury_causes,
  JSONExtractString(if(op = 'd', before_data, after_data), 'mce_status') AS mce_status,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'gin_medical_certificates'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
