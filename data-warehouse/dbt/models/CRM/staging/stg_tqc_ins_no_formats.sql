-- source: CRM.tq_crm.tqc_ins_no_formats  topic: CRM_tq_crm_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'inf_agn_code') AS inf_agn_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'inf_agn_polnoformat') AS inf_agn_polnoformat,
  JSONExtractString(if(op = 'd', before_data, after_data), 'inf_agn_polnoserial') AS inf_agn_polnoserial,
  JSONExtractString(if(op = 'd', before_data, after_data), 'inf_agn_polnosrlength') AS inf_agn_polnosrlength,
  JSONExtractString(if(op = 'd', before_data, after_data), 'inf_agn_polfacrenoformat') AS inf_agn_polfacrenoformat,
  JSONExtractString(if(op = 'd', before_data, after_data), 'inf_agn_polfacrenoserial') AS inf_agn_polfacrenoserial,
  JSONExtractString(if(op = 'd', before_data, after_data), 'inf_agn_polfacresrlength') AS inf_agn_polfacresrlength,
  JSONExtractString(if(op = 'd', before_data, after_data), 'inf_agn_endosnoformat') AS inf_agn_endosnoformat,
  JSONExtractString(if(op = 'd', before_data, after_data), 'inf_agn_endosserial') AS inf_agn_endosserial,
  JSONExtractString(if(op = 'd', before_data, after_data), 'inf_agn_endossrlength') AS inf_agn_endossrlength,
  JSONExtractString(if(op = 'd', before_data, after_data), 'inf_agn_endosfacreformat') AS inf_agn_endosfacreformat,
  JSONExtractString(if(op = 'd', before_data, after_data), 'inf_agn_endosfacreserial') AS inf_agn_endosfacreserial,
  JSONExtractString(if(op = 'd', before_data, after_data), 'inf_agn_endosfacresrlength') AS inf_agn_endosfacresrlength,
  JSONExtractString(if(op = 'd', before_data, after_data), 'inf_agn_marinenoformat') AS inf_agn_marinenoformat,
  JSONExtractString(if(op = 'd', before_data, after_data), 'inf_agn_marineserial') AS inf_agn_marineserial,
  JSONExtractString(if(op = 'd', before_data, after_data), 'inf_agn_marinesrlength') AS inf_agn_marinesrlength,
  JSONExtractString(if(op = 'd', before_data, after_data), 'inf_agn_claimnoformat') AS inf_agn_claimnoformat,
  JSONExtractString(if(op = 'd', before_data, after_data), 'inf_agn_claimserial') AS inf_agn_claimserial,
  JSONExtractString(if(op = 'd', before_data, after_data), 'inf_agn_claimsrlength') AS inf_agn_claimsrlength,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.CRM_tq_crm_reference
WHERE source_table = 'tqc_ins_no_formats'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
