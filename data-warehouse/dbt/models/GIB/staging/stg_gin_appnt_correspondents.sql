-- source: GIB.tq_gis.gin_appnt_correspondents  topic: GIB_tq_gis_medium
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'apco_code') AS apco_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'apco_cor_code') AS apco_cor_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'apco_cmb_claim_no') AS apco_cmb_claim_no,
  JSONExtractString(if(op = 'd', before_data, after_data), 'apco_appnt_dt') AS apco_appnt_dt,
  JSONExtractString(if(op = 'd', before_data, after_data), 'apco_case_no') AS apco_case_no,
  JSONExtractString(if(op = 'd', before_data, after_data), 'apco_authorised') AS apco_authorised,
  JSONExtractString(if(op = 'd', before_data, after_data), 'apco_authorised_by') AS apco_authorised_by,
  JSONExtractString(if(op = 'd', before_data, after_data), 'apco_authorised_dt') AS apco_authorised_dt,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'apco_per_code') AS apco_per_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'apco_appointed_by_intermediary') AS apco_appointed_by_intermediary,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'apco_tpi_code') AS apco_tpi_code,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_medium
WHERE source_table = 'gin_appnt_correspondents'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
