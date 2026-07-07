-- source: GIB.tq_gis.tex_agencies  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'agn_code')  AS agn_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'agn_acc_no') AS agn_acc_no,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'agn_agent_commission') AS agn_agent_commission,
  JSONExtractString(if(op = 'd', before_data, after_data), 'agn_date_created') AS agn_date_created,
  JSONExtractString(if(op = 'd', before_data, after_data), 'agn_credit_allowed') AS agn_credit_allowed,
  JSONExtractString(if(op = 'd', before_data, after_data), 'agn_ira_regno') AS agn_ira_regno,
  JSONExtractString(if(op = 'd', before_data, after_data), 'agn_name') AS agn_name,
  JSONExtractString(if(op = 'd', before_data, after_data), 'agn_pin')  AS agn_pin,
  JSONExtractString(if(op = 'd', before_data, after_data), 'agn_sht_desc') AS agn_sht_desc,
  JSONExtractString(if(op = 'd', before_data, after_data), 'agn_status') AS agn_status,
  JSONExtractString(if(op = 'd', before_data, after_data), 'agn_status_eff_date') AS agn_status_eff_date,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'agn_agent_wht_tax') AS agn_agent_wht_tax,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'agn_act_code') AS agn_act_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'agn_add_code') AS agn_add_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'agn_cou_code') AS agn_cou_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'agn_ld_code') AS agn_ld_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'agn_twn_code') AS agn_twn_code,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'tex_agencies'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
