-- source: GIB.tq_gis.gin_cert_sch_details  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractString(if(op = 'd', before_data, after_data), 'csd_cs_schedule_no') AS csd_cs_schedule_no,
  JSONExtractString(if(op = 'd', before_data, after_data), 'csd_ipu_property_id') AS csd_ipu_property_id,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'csd_cert_no') AS csd_cert_no,
  JSONExtractString(if(op = 'd', before_data, after_data), 'csd_cert_wef') AS csd_cert_wef,
  JSONExtractString(if(op = 'd', before_data, after_data), 'csd_cert_wet') AS csd_cert_wet,
  JSONExtractString(if(op = 'd', before_data, after_data), 'csd_issue_date') AS csd_issue_date,
  JSONExtractString(if(op = 'd', before_data, after_data), 'csd_status') AS csd_status,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'csd_ct_code') AS csd_ct_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'csd_ct_sht_desc') AS csd_ct_sht_desc,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'csd_pro_code') AS csd_pro_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'csd_pro_sht_desc') AS csd_pro_sht_desc,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'csd_cer_code') AS csd_cer_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'csd_cer_lot_id') AS csd_cer_lot_id,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'csd_ipu_id') AS csd_ipu_id,
  JSONExtractString(if(op = 'd', before_data, after_data), 'csd_pol_policy_no') AS csd_pol_policy_no,
  JSONExtractString(if(op = 'd', before_data, after_data), 'csd_ren_endos_no') AS csd_ren_endos_no,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'gin_cert_sch_details'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
