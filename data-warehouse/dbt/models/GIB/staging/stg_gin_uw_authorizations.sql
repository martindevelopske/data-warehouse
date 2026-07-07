-- source: GIB.tq_gis.gin_uw_authorizations  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'gua_code')  AS gua_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'gua_spsal_code') AS gua_spsal_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'gua_sprsa_code') AS gua_sprsa_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'gua_level') AS gua_level,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'gua_tot_levels') AS gua_tot_levels,
  JSONExtractString(if(op = 'd', before_data, after_data), 'gua_authorized') AS gua_authorized,
  JSONExtractString(if(op = 'd', before_data, after_data), 'gua_authorized_date') AS gua_authorized_date,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'gua_authorized_usr_code') AS gua_authorized_usr_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'gua_pol_batch_no') AS gua_pol_batch_no,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'gua_ggt_trans_no') AS gua_ggt_trans_no,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'gua_approver_id') AS gua_approver_id,
  JSONExtractString(if(op = 'd', before_data, after_data), 'gua_approver_type') AS gua_approver_type,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'gin_uw_authorizations'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
