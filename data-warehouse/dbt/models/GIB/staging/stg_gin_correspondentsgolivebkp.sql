-- source: GIB.tq_gis.gin_correspondentsgolivebkp  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'cor_code')  AS cor_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'cor_name') AS cor_name,
  JSONExtractString(if(op = 'd', before_data, after_data), 'cor_post_add') AS cor_post_add,
  JSONExtractString(if(op = 'd', before_data, after_data), 'cor_town') AS cor_town,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'cor_cou_code') AS cor_cou_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'cor_type') AS cor_type,
  JSONExtractString(if(op = 'd', before_data, after_data), 'cor_phone') AS cor_phone,
  JSONExtractString(if(op = 'd', before_data, after_data), 'cor_fax')  AS cor_fax,
  JSONExtractString(if(op = 'd', before_data, after_data), 'cor_email') AS cor_email,
  JSONExtractString(if(op = 'd', before_data, after_data), 'cor_title') AS cor_title,
  JSONExtractString(if(op = 'd', before_data, after_data), 'cor_zip')  AS cor_zip,
  JSONExtractString(if(op = 'd', before_data, after_data), 'cor_physical_address') AS cor_physical_address,
  JSONExtractString(if(op = 'd', before_data, after_data), 'cor_contact') AS cor_contact,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'cor_cort_code') AS cor_cort_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'cor_pin_no') AS cor_pin_no,
  JSONExtractString(if(op = 'd', before_data, after_data), 'cor_vat_no') AS cor_vat_no,
  JSONExtractString(if(op = 'd', before_data, after_data), 'cor_bank_acc_no') AS cor_bank_acc_no,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'cor_bbr_code') AS cor_bbr_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'cor_mobile_phone') AS cor_mobile_phone,
  JSONExtractString(if(op = 'd', before_data, after_data), 'cor_bbr_swift_code') AS cor_bbr_swift_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'town')      AS town,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'gin_correspondentsgolivebkp'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
