-- source: GIB.tq_gis.web_pol_beneficiaries  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'wpb_code')  AS wpb_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'wpb_pol_batch_no') AS wpb_pol_batch_no,
  JSONExtractString(if(op = 'd', before_data, after_data), 'wpb_name') AS wpb_name,
  JSONExtractString(if(op = 'd', before_data, after_data), 'wpb_contact') AS wpb_contact,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'web_pol_beneficiaries'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
