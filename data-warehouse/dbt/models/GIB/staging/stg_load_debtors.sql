-- source: GIB.tq_gis.load_debtors  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'id')        AS id,
  JSONExtractString(if(op = 'd', before_data, after_data), 'act_type') AS act_type,
  JSONExtractString(if(op = 'd', before_data, after_data), 'debtor_ac') AS debtor_ac,
  JSONExtractString(if(op = 'd', before_data, after_data), 'trn_date') AS trn_date,
  JSONExtractString(if(op = 'd', before_data, after_data), 'tran_ty')  AS tran_ty,
  JSONExtractString(if(op = 'd', before_data, after_data), 'trn_no')   AS trn_no,
  JSONExtractString(if(op = 'd', before_data, after_data), 'policy_claim_number') AS policy_claim_number,
  JSONExtractString(if(op = 'd', before_data, after_data), 'client_code') AS client_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'gross_amount') AS gross_amount,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 's_duty')    AS s_duty,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 't_levy')    AS t_levy,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'o_extras')  AS o_extras,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'brok_comm') AS brok_comm,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'wh_tax')    AS wh_tax,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'settled')   AS settled,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'net_due')   AS net_due,
  JSONExtractString(if(op = 'd', before_data, after_data), 'a_mtran_tran_type') AS a_mtran_tran_type,
  JSONExtractString(if(op = 'd', before_data, after_data), 'a_mtran_dc') AS a_mtran_dc,
  JSONExtractString(if(op = 'd', before_data, after_data), 'a_mtran_client_type') AS a_mtran_client_type,
  JSONExtractString(if(op = 'd', before_data, after_data), 'a_mtran_client_code') AS a_mtran_client_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'a_trans_code') AS a_trans_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'a_prp_code') AS a_prp_code,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'load_debtors'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
