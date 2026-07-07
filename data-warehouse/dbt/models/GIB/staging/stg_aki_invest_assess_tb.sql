-- source: GIB.tq_gis.aki_invest_assess_tb  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractString(if(op = 'd', before_data, after_data), 'contact_name') AS contact_name,
  JSONExtractString(if(op = 'd', before_data, after_data), 'internal_yes') AS internal_yes,
  JSONExtractString(if(op = 'd', before_data, after_data), 'provider_name') AS provider_name,
  JSONExtractString(if(op = 'd', before_data, after_data), 'claim_verdict') AS claim_verdict,
  JSONExtractString(if(op = 'd', before_data, after_data), 'spr_postal_addr') AS spr_postal_addr,
  JSONExtractString(if(op = 'd', before_data, after_data), 'spr_pin')  AS spr_pin,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'aki_invest_assess_tb'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
