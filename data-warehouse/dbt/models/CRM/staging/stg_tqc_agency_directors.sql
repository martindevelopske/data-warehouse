-- source: CRM.tq_crm.tqc_agency_directors  topic: CRM_tq_crm_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'adir_code') AS adir_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'adir_agn_code') AS adir_agn_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'adir_year') AS adir_year,
  JSONExtractString(if(op = 'd', before_data, after_data), 'adir_name') AS adir_name,
  JSONExtractString(if(op = 'd', before_data, after_data), 'adir_qualifications') AS adir_qualifications,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'adir_pct_holdg') AS adir_pct_holdg,
  JSONExtractString(if(op = 'd', before_data, after_data), 'adir_designation') AS adir_designation,
  JSONExtractString(if(op = 'd', before_data, after_data), 'adir_principle') AS adir_principle,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'adir_cou_code') AS adir_cou_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'adir_phone_number') AS adir_phone_number,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.CRM_tq_crm_reference
WHERE source_table = 'tqc_agency_directors'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
