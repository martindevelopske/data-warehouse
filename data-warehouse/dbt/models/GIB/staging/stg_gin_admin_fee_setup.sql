-- source: GIB.tq_gis.gin_admin_fee_setup  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'afs_code')  AS afs_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'afs_agn_code') AS afs_agn_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'afs_clnt_code') AS afs_clnt_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'afs_pol_policy_no') AS afs_pol_policy_no,
  JSONExtractString(if(op = 'd', before_data, after_data), 'afs_wef')  AS afs_wef,
  JSONExtractString(if(op = 'd', before_data, after_data), 'afs_wet')  AS afs_wet,
  JSONExtractString(if(op = 'd', before_data, after_data), 'afs_date') AS afs_date,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'afs_agn_rate') AS afs_agn_rate,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'afs_clnt_rate') AS afs_clnt_rate,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'afs_pol_rate') AS afs_pol_rate,
  JSONExtractString(if(op = 'd', before_data, after_data), 'afs_whtax_applicable') AS afs_whtax_applicable,
  JSONExtractString(if(op = 'd', before_data, after_data), 'afs_prepared_by') AS afs_prepared_by,
  JSONExtractString(if(op = 'd', before_data, after_data), 'afs_prepared_date') AS afs_prepared_date,
  JSONExtractString(if(op = 'd', before_data, after_data), 'afs_updated_by') AS afs_updated_by,
  JSONExtractString(if(op = 'd', before_data, after_data), 'afs_updated_date') AS afs_updated_date,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'gin_admin_fee_setup'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
