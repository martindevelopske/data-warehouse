-- source: GIB.tq_gis.gin_treaty_participants_drp  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'trpa_agnt_agent_code') AS trpa_agnt_agent_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'trpa_agnt_sht_desc') AS trpa_agnt_sht_desc,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'trpa_rei_code') AS trpa_rei_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'trpa_uw_year') AS trpa_uw_year,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'trpa_comp_rate') AS trpa_comp_rate,
  JSONExtractString(if(op = 'd', before_data, after_data), 'trpa_rei_prem_taxable') AS trpa_rei_prem_taxable,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'trpa_trs_code') AS trpa_trs_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'trpa_trs_sht_desc') AS trpa_trs_sht_desc,
  JSONExtractString(if(op = 'd', before_data, after_data), 'trpa_gl_account') AS trpa_gl_account,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'trpa_code') AS trpa_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'trpa_part_type') AS trpa_part_type,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'trpa_br_agn_code') AS trpa_br_agn_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'trpa_br_agn_sht_desc') AS trpa_br_agn_sht_desc,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'trpa_prem_tax_rate') AS trpa_prem_tax_rate,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'trpa_div_fact') AS trpa_div_fact,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'trpa_recovery_pct') AS trpa_recovery_pct,
  JSONExtractString(if(op = 'd', before_data, after_data), 'trpa_gl_rcvbl_account') AS trpa_gl_rcvbl_account,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'gin_treaty_participants_drp'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
