-- source: GIB.tq_gis.gin_workmens_comp_props  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'wcp_code')  AS wcp_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'wcp_law')  AS wcp_law,
  JSONExtractString(if(op = 'd', before_data, after_data), 'wcp_law_obliged') AS wcp_law_obliged,
  JSONExtractString(if(op = 'd', before_data, after_data), 'wcp_machinery') AS wcp_machinery,
  JSONExtractString(if(op = 'd', before_data, after_data), 'wcp_boilers') AS wcp_boilers,
  JSONExtractString(if(op = 'd', before_data, after_data), 'wcp_prem_sec') AS wcp_prem_sec,
  JSONExtractString(if(op = 'd', before_data, after_data), 'wcp_chemicals') AS wcp_chemicals,
  JSONExtractString(if(op = 'd', before_data, after_data), 'wcp_radio_active_sub') AS wcp_radio_active_sub,
  JSONExtractString(if(op = 'd', before_data, after_data), 'wcp_pol_type') AS wcp_pol_type,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'wcp_ipp_code') AS wcp_ipp_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'wcp_ipu_code') AS wcp_ipu_code,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'gin_workmens_comp_props'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
