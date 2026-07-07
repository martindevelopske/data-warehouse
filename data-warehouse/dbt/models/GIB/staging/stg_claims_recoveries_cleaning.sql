-- source: GIB.tq_gis.claims_recoveries_cleaning  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractString(if(op = 'd', before_data, after_data), 'claim_no') AS claim_no,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'os_before') AS os_before,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'os_after')  AS os_after,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'auth_os')   AS auth_os,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'unauth_os') AS unauth_os,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'auth_rsv')  AS auth_rsv,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'unauth_rsv') AS unauth_rsv,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'auth_pymnts') AS auth_pymnts,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'unauth_pymnts') AS unauth_pymnts,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'auth_rcvry') AS auth_rcvry,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'unauth_rcvry') AS unauth_rcvry,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'new_formula_os') AS new_formula_os,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'old_formula_incurred') AS old_formula_incurred,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'new_formula_incurred') AS new_formula_incurred,
  JSONExtractString(if(op = 'd', before_data, after_data), 'cleaned')  AS cleaned,
  JSONExtractString(if(op = 'd', before_data, after_data), 'clm_status') AS clm_status,
  JSONExtractString(if(op = 'd', before_data, after_data), 'remarks')  AS remarks,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'clm_dateno') AS clm_dateno,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'claims_recoveries_cleaning'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
