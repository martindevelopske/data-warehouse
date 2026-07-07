-- source: GIB.tq_gis.gin_fire_props  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'fire_code') AS fire_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'fire_ipu_code') AS fire_ipu_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'fire_bldg_owner_occupier') AS fire_bldg_owner_occupier,
  JSONExtractString(if(op = 'd', before_data, after_data), 'fire_lighted') AS fire_lighted,
  JSONExtractString(if(op = 'd', before_data, after_data), 'fire_prev_fire_prem') AS fire_prev_fire_prem,
  JSONExtractString(if(op = 'd', before_data, after_data), 'fire_bankrupt') AS fire_bankrupt,
  JSONExtractString(if(op = 'd', before_data, after_data), 'fire_pol_assign') AS fire_pol_assign,
  JSONExtractString(if(op = 'd', before_data, after_data), 'fire_stove_particulars') AS fire_stove_particulars,
  JSONExtractString(if(op = 'd', before_data, after_data), 'fire_manuf_process') AS fire_manuf_process,
  JSONExtractString(if(op = 'd', before_data, after_data), 'fire_harzadous_goods') AS fire_harzadous_goods,
  JSONExtractString(if(op = 'd', before_data, after_data), 'fire_bldg_details') AS fire_bldg_details,
  JSONExtractString(if(op = 'd', before_data, after_data), 'fire_any_buss_details') AS fire_any_buss_details,
  JSONExtractString(if(op = 'd', before_data, after_data), 'fire_books_locked_dtls') AS fire_books_locked_dtls,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'fire_qr_code') AS fire_qr_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'fire_qsr_code') AS fire_qsr_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'fire_location') AS fire_location,
  JSONExtractString(if(op = 'd', before_data, after_data), 'fire_bldg_no_floors') AS fire_bldg_no_floors,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'gin_fire_props'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
