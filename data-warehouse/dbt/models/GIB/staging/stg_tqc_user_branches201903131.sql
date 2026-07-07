-- source: GIB.tq_gis.tqc_user_branches201903131  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'usb_code')  AS usb_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'usb_brn_code') AS usb_brn_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'usb_usr_code') AS usb_usr_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'usb_status') AS usb_status,
  JSONExtractString(if(op = 'd', before_data, after_data), 'usb_dflt_brn') AS usb_dflt_brn,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'tqc_user_branches201903131'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
