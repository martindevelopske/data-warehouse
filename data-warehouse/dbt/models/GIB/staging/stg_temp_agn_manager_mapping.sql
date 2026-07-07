-- source: GIB.tq_gis.temp_agn_manager_mapping  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractString(if(op = 'd', before_data, after_data), 'account_type') AS account_type,
  JSONExtractString(if(op = 'd', before_data, after_data), 'status')   AS status,
  JSONExtractString(if(op = 'd', before_data, after_data), 'agn_branch') AS agn_branch,
  JSONExtractString(if(op = 'd', before_data, after_data), 'correct_branch') AS correct_branch,
  JSONExtractString(if(op = 'd', before_data, after_data), 'agn_sht_desc') AS agn_sht_desc,
  JSONExtractString(if(op = 'd', before_data, after_data), 'agn_name') AS agn_name,
  JSONExtractString(if(op = 'd', before_data, after_data), 'agn_pin')  AS agn_pin,
  JSONExtractString(if(op = 'd', before_data, after_data), 'agn_ira_no') AS agn_ira_no,
  JSONExtractString(if(op = 'd', before_data, after_data), 'agn_account_manager') AS agn_account_manager,
  JSONExtractString(if(op = 'd', before_data, after_data), 'correct_account_manager') AS correct_account_manager,
  JSONExtractString(if(op = 'd', before_data, after_data), 'agn_email') AS agn_email,
  JSONExtractString(if(op = 'd', before_data, after_data), 'agn_contacts') AS agn_contacts,
  JSONExtractString(if(op = 'd', before_data, after_data), 'physical_address') AS physical_address,
  JSONExtractString(if(op = 'd', before_data, after_data), 'agn_bank') AS agn_bank,
  JSONExtractString(if(op = 'd', before_data, after_data), 'agn_bank_branch') AS agn_bank_branch,
  JSONExtractString(if(op = 'd', before_data, after_data), 'agn_bank_acc_no') AS agn_bank_acc_no,
  JSONExtractString(if(op = 'd', before_data, after_data), 'date_created') AS date_created,
  JSONExtractString(if(op = 'd', before_data, after_data), 'created_by') AS created_by,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'pk')        AS pk,
  JSONExtractString(if(op = 'd', before_data, after_data), 'loaded')   AS loaded,
  JSONExtractString(if(op = 'd', before_data, after_data), 'error_msg') AS error_msg,
  JSONExtractString(if(op = 'd', before_data, after_data), 'acc_manager_updated') AS acc_manager_updated,
  JSONExtractString(if(op = 'd', before_data, after_data), 'agn_branch_update') AS agn_branch_update,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'temp_agn_manager_mapping'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
