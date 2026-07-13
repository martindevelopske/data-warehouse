-- source: COP.tq_crm.tqc_user_branches  topic: COP_tq_crm_reference
SELECT DISTINCT
  if(JSONHas(if(op = 'd', before_data, after_data), 'USB_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'USB_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'usb_code')) AS usb_code,
  if(JSONHas(if(op = 'd', before_data, after_data), 'USB_BRN_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'USB_BRN_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'usb_brn_code')) AS usb_brn_code,
  if(JSONHas(if(op = 'd', before_data, after_data), 'USB_USR_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'USB_USR_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'usb_usr_code')) AS usb_usr_code,
  if(JSONHas(if(op = 'd', before_data, after_data), 'USB_STATUS'), JSONExtractString(if(op = 'd', before_data, after_data), 'USB_STATUS'), JSONExtractString(if(op = 'd', before_data, after_data), 'usb_status')) AS usb_status,
  if(JSONHas(if(op = 'd', before_data, after_data), 'USB_DFLT_BRN'), JSONExtractString(if(op = 'd', before_data, after_data), 'USB_DFLT_BRN'), JSONExtractString(if(op = 'd', before_data, after_data), 'usb_dflt_brn')) AS usb_dflt_brn,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.COP_tq_crm_reference
WHERE lower(source_table) = 'tqc_user_branches'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
