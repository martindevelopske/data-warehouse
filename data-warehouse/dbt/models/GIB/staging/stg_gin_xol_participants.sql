-- source: GIB.tq_gis.gin_xol_participants  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'xolp_agnt_agent_code') AS xolp_agnt_agent_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'xolp_agnt_sht_desc') AS xolp_agnt_sht_desc,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'xolp_xols_code') AS xolp_xols_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'xolp_rate') AS xolp_rate,
  JSONExtractString(if(op = 'd', before_data, after_data), 'xolp_taxable') AS xolp_taxable,
  JSONExtractString(if(op = 'd', before_data, after_data), 'xolp_rein_taxable') AS xolp_rein_taxable,
  JSONExtractString(if(op = 'd', before_data, after_data), 'xolp_gl_account') AS xolp_gl_account,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'xolp_xas_code') AS xolp_xas_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'xolp_code') AS xolp_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'xolp_part_type') AS xolp_part_type,
  JSONExtractString(if(op = 'd', before_data, after_data), 'xolp_br_agn_sht_desc') AS xolp_br_agn_sht_desc,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'xolp_br_agn_code') AS xolp_br_agn_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'xolp_cpm_mode') AS xolp_cpm_mode,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'xolp_rein_taxrate') AS xolp_rein_taxrate,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'gin_xol_participants'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
