-- source: CRM.tq_crm.tqc_serv_prv_activities  topic: CRM_tq_crm_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'spa_code')  AS spa_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'spa_spt_code') AS spa_spt_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'spa_spt_sht_desc') AS spa_spt_sht_desc,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'spa_spr_code') AS spa_spr_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'spa_spr_sht_desc') AS spa_spr_sht_desc,
  JSONExtractString(if(op = 'd', before_data, after_data), 'spt_main_act') AS spt_main_act,
  JSONExtractString(if(op = 'd', before_data, after_data), 'spa_desc') AS spa_desc,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'spa_spta_code') AS spa_spta_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'spa_restrict_on_debit_balance') AS spa_restrict_on_debit_balance,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.CRM_tq_crm_reference
WHERE source_table = 'tqc_serv_prv_activities'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
