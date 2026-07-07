-- source: CRM.tq_crm.tqc_camp_contact  topic: CRM_tq_crm_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'cmc_code')  AS cmc_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'cmc_agn_code') AS cmc_agn_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'cmc_date') AS cmc_date,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'cmc_cmp_code') AS cmc_cmp_code,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.CRM_tq_crm_reference
WHERE source_table = 'tqc_camp_contact'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
