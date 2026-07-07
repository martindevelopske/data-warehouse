-- source: GIB.tq_gis.gin_screens  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractString(if(op = 'd', before_data, after_data), 'screen_code') AS screen_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'screen_desc') AS screen_desc,
  JSONExtractString(if(op = 'd', before_data, after_data), 'screen_help_content') AS screen_help_content,
  JSONExtractString(if(op = 'd', before_data, after_data), 'screen_level') AS screen_level,
  JSONExtractString(if(op = 'd', before_data, after_data), 'screen_name') AS screen_name,
  JSONExtractString(if(op = 'd', before_data, after_data), 'screen_title') AS screen_title,
  JSONExtractString(if(op = 'd', before_data, after_data), 'screen_risk_report_name') AS screen_risk_report_name,
  JSONExtractString(if(op = 'd', before_data, after_data), 'screen_pol_schedule') AS screen_pol_schedule,
  JSONExtractString(if(op = 'd', before_data, after_data), 'screen_type') AS screen_type,
  JSONExtractString(if(op = 'd', before_data, after_data), 'screen_sch_report_name') AS screen_sch_report_name,
  JSONExtractString(if(op = 'd', before_data, after_data), 'screen_endorse_schedule') AS screen_endorse_schedule,
  JSONExtractString(if(op = 'd', before_data, after_data), 'screen_rsknote_name') AS screen_rsknote_name,
  JSONExtractString(if(op = 'd', before_data, after_data), 'screen_rnwl_certs') AS screen_rnwl_certs,
  JSONExtractString(if(op = 'd', before_data, after_data), 'screen_rnwl_notc') AS screen_rnwl_notc,
  JSONExtractString(if(op = 'd', before_data, after_data), 'screen_sched_required') AS screen_sched_required,
  JSONExtractString(if(op = 'd', before_data, after_data), 'screen_fleet_name') AS screen_fleet_name,
  JSONExtractString(if(op = 'd', before_data, after_data), 'screen_cert_report_name') AS screen_cert_report_name,
  JSONExtractString(if(op = 'd', before_data, after_data), 'screen_pol_doc_name') AS screen_pol_doc_name,
  JSONExtractString(if(op = 'd', before_data, after_data), 'screen_pol_doc_rsknote_name') AS screen_pol_doc_rsknote_name,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'screen_id') AS screen_id,
  JSONExtractString(if(op = 'd', before_data, after_data), 'screen_show_default_risks') AS screen_show_default_risks,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'screen_no_of_risks') AS screen_no_of_risks,
  JSONExtractString(if(op = 'd', before_data, after_data), 'screen_show_si') AS screen_show_si,
  JSONExtractString(if(op = 'd', before_data, after_data), 'screen_json_data') AS screen_json_data,
  JSONExtractString(if(op = 'd', before_data, after_data), 'screen_rsknote_name_xml') AS screen_rsknote_name_xml,
  JSONExtractString(if(op = 'd', before_data, after_data), 'screen_version') AS screen_version,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'screen_organization_code') AS screen_organization_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'screen_coversumm_name') AS screen_coversumm_name,
  JSONExtractString(if(op = 'd', before_data, after_data), 'screen_clm_sch_report') AS screen_clm_sch_report,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'gin_screens'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
