-- source: CRM.tq_crm.tqc_serv_prov_underwriters  topic: CRM_tq_crm_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'spu_code')  AS spu_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'spu_agn_code') AS spu_agn_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'spu_agn_name') AS spu_agn_name,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'spu_spr_code') AS spu_spr_code,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.CRM_tq_crm_reference
WHERE source_table = 'tqc_serv_prov_underwriters'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
