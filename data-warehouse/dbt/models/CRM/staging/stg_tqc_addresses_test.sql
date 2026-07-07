-- source: CRM.tq_crm.tqc_addresses_test  topic: CRM_tq_crm_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'addr_code') AS addr_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'addr_created_by') AS addr_created_by,
  JSONExtractString(if(op = 'd', before_data, after_data), 'addr_created_date') AS addr_created_date,
  JSONExtractString(if(op = 'd', before_data, after_data), 'addr_modified_by') AS addr_modified_by,
  JSONExtractString(if(op = 'd', before_data, after_data), 'addr_modified_date') AS addr_modified_date,
  JSONExtractString(if(op = 'd', before_data, after_data), 'addr_box_no') AS addr_box_no,
  JSONExtractString(if(op = 'd', before_data, after_data), 'addr_estate') AS addr_estate,
  JSONExtractString(if(op = 'd', before_data, after_data), 'addr_fax') AS addr_fax,
  JSONExtractString(if(op = 'd', before_data, after_data), 'addr_house') AS addr_house,
  JSONExtractString(if(op = 'd', before_data, after_data), 'addr_utility_address') AS addr_utility_address,
  JSONExtractString(if(op = 'd', before_data, after_data), 'addr_phonenumber') AS addr_phonenumber,
  JSONExtractString(if(op = 'd', before_data, after_data), 'addr_physical_addr') AS addr_physical_addr,
  JSONExtractString(if(op = 'd', before_data, after_data), 'addr_postal_code') AS addr_postal_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'addr_residence_town') AS addr_residence_town,
  JSONExtractString(if(op = 'd', before_data, after_data), 'addr_road') AS addr_road,
  JSONExtractString(if(op = 'd', before_data, after_data), 'addr_utility_proof') AS addr_utility_proof,
  JSONExtractString(if(op = 'd', before_data, after_data), 'addr_zip') AS addr_zip,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'addr_cou_code') AS addr_cou_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'addr_sts_code') AS addr_sts_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'addr_town_code') AS addr_town_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'sequence_name') AS sequence_name,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'next_val')  AS next_val,
  JSONExtractString(if(op = 'd', before_data, after_data), 'addr_tpa_code') AS addr_tpa_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'addr_phone_number') AS addr_phone_number,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.CRM_tq_crm_reference
WHERE source_table = 'tqc_addresses_test'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
