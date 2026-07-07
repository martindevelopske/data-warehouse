-- source: GIB.tq_gis.gin_treaty_participant_details  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'trpd_agnt_agent_code') AS trpd_agnt_agent_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'trpd_agnt_sht_desc') AS trpd_agnt_sht_desc,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'trpd_rei_code') AS trpd_rei_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'trpd_uw_year') AS trpd_uw_year,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'trpd_comp_rate') AS trpd_comp_rate,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'trpd_trs_code') AS trpd_trs_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'trpd_trpa_agnt_agent_code') AS trpd_trpa_agnt_agent_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'trpd_trs_sht_desc') AS trpd_trs_sht_desc,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'gin_treaty_participant_details'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
