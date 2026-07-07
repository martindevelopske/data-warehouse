-- source: GIB.tq_gis.gin_all_risks_props  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'arp_code')  AS arp_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'arp_prev_clms') AS arp_prev_clms,
  JSONExtractString(if(op = 'd', before_data, after_data), 'arp_fam_property') AS arp_fam_property,
  JSONExtractString(if(op = 'd', before_data, after_data), 'arp_jeweler_name') AS arp_jeweler_name,
  JSONExtractString(if(op = 'd', before_data, after_data), 'arp_jeweler_add') AS arp_jeweler_add,
  JSONExtractString(if(op = 'd', before_data, after_data), 'arp_dt_last_exam') AS arp_dt_last_exam,
  JSONExtractString(if(op = 'd', before_data, after_data), 'arp_photo_equip') AS arp_photo_equip,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'arp_ipp_code') AS arp_ipp_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'arp_ipu_code') AS arp_ipu_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'arp_present_insurance') AS arp_present_insurance,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'arp_present_amount') AS arp_present_amount,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'arp_qr_code') AS arp_qr_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'arp_qsr_code') AS arp_qsr_code,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'gin_all_risks_props'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
