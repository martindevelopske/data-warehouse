-- source: GIB.tq_gis.gin_appnt_tp_payees  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'aptpp_code') AS aptpp_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'aptpp_cbp_code') AS aptpp_cbp_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'aptpp_cmb_claim_no') AS aptpp_cmb_claim_no,
  JSONExtractString(if(op = 'd', before_data, after_data), 'aptpp_appnt_dt') AS aptpp_appnt_dt,
  JSONExtractString(if(op = 'd', before_data, after_data), 'aptpp_reason') AS aptpp_reason,
  JSONExtractString(if(op = 'd', before_data, after_data), 'aptpp_created_by') AS aptpp_created_by,
  JSONExtractString(if(op = 'd', before_data, after_data), 'aptpp_authorised') AS aptpp_authorised,
  JSONExtractString(if(op = 'd', before_data, after_data), 'aptpp_authorised_by') AS aptpp_authorised_by,
  JSONExtractString(if(op = 'd', before_data, after_data), 'aptpp_authorised_dt') AS aptpp_authorised_dt,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'gin_appnt_tp_payees'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
