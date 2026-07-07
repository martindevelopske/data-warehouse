-- source: GIB.tq_gis.gin_fire_conloss_props  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'fclp_code') AS fclp_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'fclp_business_type') AS fclp_business_type,
  JSONExtractString(if(op = 'd', before_data, after_data), 'fclp_bus_addr') AS fclp_bus_addr,
  JSONExtractString(if(op = 'd', before_data, after_data), 'fclp_bus_proces') AS fclp_bus_proces,
  JSONExtractString(if(op = 'd', before_data, after_data), 'fclp_auditor') AS fclp_auditor,
  JSONExtractString(if(op = 'd', before_data, after_data), 'fclp_auditor_addr') AS fclp_auditor_addr,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'fclp_audit_freq') AS fclp_audit_freq,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'fclp_bus_period') AS fclp_bus_period,
  JSONExtractString(if(op = 'd', before_data, after_data), 'fclp_comp_basis') AS fclp_comp_basis,
  JSONExtractString(if(op = 'd', before_data, after_data), 'fclp_building_owner') AS fclp_building_owner,
  JSONExtractString(if(op = 'd', before_data, after_data), 'fclp_indemnity_prd') AS fclp_indemnity_prd,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'fclp_ipp_code') AS fclp_ipp_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'fclp_ipu_code') AS fclp_ipu_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'fclp_lighted_heated') AS fclp_lighted_heated,
  JSONExtractString(if(op = 'd', before_data, after_data), 'fclp_premises_fire') AS fclp_premises_fire,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'gin_fire_conloss_props'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
