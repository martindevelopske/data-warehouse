-- source: COP.tq_crm.tqc_ins_no_formats  topic: COP_tq_crm_reference
SELECT DISTINCT
  if(JSONHas(if(op = 'd', before_data, after_data), 'INF_AGN_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'INF_AGN_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'inf_agn_code')) AS inf_agn_code,
  if(JSONHas(if(op = 'd', before_data, after_data), 'INF_AGN_POLNOFORMAT'), JSONExtractString(if(op = 'd', before_data, after_data), 'INF_AGN_POLNOFORMAT'), JSONExtractString(if(op = 'd', before_data, after_data), 'inf_agn_polnoformat')) AS inf_agn_polnoformat,
  if(JSONHas(if(op = 'd', before_data, after_data), 'INF_AGN_POLNOSERIAL'), JSONExtractString(if(op = 'd', before_data, after_data), 'INF_AGN_POLNOSERIAL'), JSONExtractString(if(op = 'd', before_data, after_data), 'inf_agn_polnoserial')) AS inf_agn_polnoserial,
  if(JSONHas(if(op = 'd', before_data, after_data), 'INF_AGN_POLNOSRLENGTH'), JSONExtractString(if(op = 'd', before_data, after_data), 'INF_AGN_POLNOSRLENGTH'), JSONExtractString(if(op = 'd', before_data, after_data), 'inf_agn_polnosrlength')) AS inf_agn_polnosrlength,
  if(JSONHas(if(op = 'd', before_data, after_data), 'INF_AGN_POLFACRENOFORMAT'), JSONExtractString(if(op = 'd', before_data, after_data), 'INF_AGN_POLFACRENOFORMAT'), JSONExtractString(if(op = 'd', before_data, after_data), 'inf_agn_polfacrenoformat')) AS inf_agn_polfacrenoformat,
  if(JSONHas(if(op = 'd', before_data, after_data), 'INF_AGN_POLFACRENOSERIAL'), JSONExtractString(if(op = 'd', before_data, after_data), 'INF_AGN_POLFACRENOSERIAL'), JSONExtractString(if(op = 'd', before_data, after_data), 'inf_agn_polfacrenoserial')) AS inf_agn_polfacrenoserial,
  if(JSONHas(if(op = 'd', before_data, after_data), 'INF_AGN_POLFACRESRLENGTH'), JSONExtractString(if(op = 'd', before_data, after_data), 'INF_AGN_POLFACRESRLENGTH'), JSONExtractString(if(op = 'd', before_data, after_data), 'inf_agn_polfacresrlength')) AS inf_agn_polfacresrlength,
  if(JSONHas(if(op = 'd', before_data, after_data), 'INF_AGN_ENDOSNOFORMAT'), JSONExtractString(if(op = 'd', before_data, after_data), 'INF_AGN_ENDOSNOFORMAT'), JSONExtractString(if(op = 'd', before_data, after_data), 'inf_agn_endosnoformat')) AS inf_agn_endosnoformat,
  if(JSONHas(if(op = 'd', before_data, after_data), 'INF_AGN_ENDOSSERIAL'), JSONExtractString(if(op = 'd', before_data, after_data), 'INF_AGN_ENDOSSERIAL'), JSONExtractString(if(op = 'd', before_data, after_data), 'inf_agn_endosserial')) AS inf_agn_endosserial,
  if(JSONHas(if(op = 'd', before_data, after_data), 'INF_AGN_ENDOSSRLENGTH'), JSONExtractString(if(op = 'd', before_data, after_data), 'INF_AGN_ENDOSSRLENGTH'), JSONExtractString(if(op = 'd', before_data, after_data), 'inf_agn_endossrlength')) AS inf_agn_endossrlength,
  if(JSONHas(if(op = 'd', before_data, after_data), 'INF_AGN_ENDOSFACREFORMAT'), JSONExtractString(if(op = 'd', before_data, after_data), 'INF_AGN_ENDOSFACREFORMAT'), JSONExtractString(if(op = 'd', before_data, after_data), 'inf_agn_endosfacreformat')) AS inf_agn_endosfacreformat,
  if(JSONHas(if(op = 'd', before_data, after_data), 'INF_AGN_ENDOSFACRESERIAL'), JSONExtractString(if(op = 'd', before_data, after_data), 'INF_AGN_ENDOSFACRESERIAL'), JSONExtractString(if(op = 'd', before_data, after_data), 'inf_agn_endosfacreserial')) AS inf_agn_endosfacreserial,
  if(JSONHas(if(op = 'd', before_data, after_data), 'INF_AGN_ENDOSFACRESRLENGTH'), JSONExtractString(if(op = 'd', before_data, after_data), 'INF_AGN_ENDOSFACRESRLENGTH'), JSONExtractString(if(op = 'd', before_data, after_data), 'inf_agn_endosfacresrlength')) AS inf_agn_endosfacresrlength,
  if(JSONHas(if(op = 'd', before_data, after_data), 'INF_AGN_MARINENOFORMAT'), JSONExtractString(if(op = 'd', before_data, after_data), 'INF_AGN_MARINENOFORMAT'), JSONExtractString(if(op = 'd', before_data, after_data), 'inf_agn_marinenoformat')) AS inf_agn_marinenoformat,
  if(JSONHas(if(op = 'd', before_data, after_data), 'INF_AGN_MARINESERIAL'), JSONExtractString(if(op = 'd', before_data, after_data), 'INF_AGN_MARINESERIAL'), JSONExtractString(if(op = 'd', before_data, after_data), 'inf_agn_marineserial')) AS inf_agn_marineserial,
  if(JSONHas(if(op = 'd', before_data, after_data), 'INF_AGN_MARINESRLENGTH'), JSONExtractString(if(op = 'd', before_data, after_data), 'INF_AGN_MARINESRLENGTH'), JSONExtractString(if(op = 'd', before_data, after_data), 'inf_agn_marinesrlength')) AS inf_agn_marinesrlength,
  if(JSONHas(if(op = 'd', before_data, after_data), 'INF_AGN_CLAIMNOFORMAT'), JSONExtractString(if(op = 'd', before_data, after_data), 'INF_AGN_CLAIMNOFORMAT'), JSONExtractString(if(op = 'd', before_data, after_data), 'inf_agn_claimnoformat')) AS inf_agn_claimnoformat,
  if(JSONHas(if(op = 'd', before_data, after_data), 'INF_AGN_CLAIMSERIAL'), JSONExtractString(if(op = 'd', before_data, after_data), 'INF_AGN_CLAIMSERIAL'), JSONExtractString(if(op = 'd', before_data, after_data), 'inf_agn_claimserial')) AS inf_agn_claimserial,
  if(JSONHas(if(op = 'd', before_data, after_data), 'INF_AGN_CLAIMSRLENGTH'), JSONExtractString(if(op = 'd', before_data, after_data), 'INF_AGN_CLAIMSRLENGTH'), JSONExtractString(if(op = 'd', before_data, after_data), 'inf_agn_claimsrlength')) AS inf_agn_claimsrlength,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.COP_tq_crm_reference
WHERE lower(source_table) = 'tqc_ins_no_formats'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
