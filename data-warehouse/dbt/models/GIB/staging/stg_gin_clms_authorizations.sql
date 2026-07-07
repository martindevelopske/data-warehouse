-- source: GIB.tq_gis.gin_clms_authorizations  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'gca_code')  AS gca_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'gca_spsal_code') AS gca_spsal_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'gca_sprsa_code') AS gca_sprsa_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'gca_level') AS gca_level,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'gca_tot_levels') AS gca_tot_levels,
  JSONExtractString(if(op = 'd', before_data, after_data), 'gca_authorized') AS gca_authorized,
  JSONExtractString(if(op = 'd', before_data, after_data), 'gca_authorized_date') AS gca_authorized_date,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'gca_authorized_usr_code') AS gca_authorized_usr_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'gca_cmb_claim_no') AS gca_cmb_claim_no,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'gca_ggt_trans_no') AS gca_ggt_trans_no,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'gca_approver_id') AS gca_approver_id,
  JSONExtractString(if(op = 'd', before_data, after_data), 'gca_approver_type') AS gca_approver_type,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'gin_clms_authorizations'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
