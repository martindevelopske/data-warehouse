-- source: GIB.tq_gis.gin_web_pa_beneficiary_sch  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'paben_code') AS paben_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'paben_ipu_code') AS paben_ipu_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'paben_beneficiary') AS paben_beneficiary,
  JSONExtractString(if(op = 'd', before_data, after_data), 'paben_addr') AS paben_addr,
  JSONExtractString(if(op = 'd', before_data, after_data), 'paben_dob') AS paben_dob,
  JSONExtractString(if(op = 'd', before_data, after_data), 'paben_ben_relation') AS paben_ben_relation,
  JSONExtractString(if(op = 'd', before_data, after_data), 'paben_id_no') AS paben_id_no,
  JSONExtractString(if(op = 'd', before_data, after_data), 'paben_email') AS paben_email,
  JSONExtractString(if(op = 'd', before_data, after_data), 'paben_passport_no') AS paben_passport_no,
  JSONExtractString(if(op = 'd', before_data, after_data), 'paben_telephone_no') AS paben_telephone_no,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'paben_proportion') AS paben_proportion,
  JSONExtractString(if(op = 'd', before_data, after_data), 'paben_type') AS paben_type,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'paben_qr_code') AS paben_qr_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'paben_pains_code') AS paben_pains_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'paben_guardian_name') AS paben_guardian_name,
  JSONExtractString(if(op = 'd', before_data, after_data), 'paben_guardian_tel') AS paben_guardian_tel,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'paben_clnt_code') AS paben_clnt_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'paben_item_no') AS paben_item_no,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'paben_qp_code') AS paben_qp_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'paben_quot_code') AS paben_quot_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'paben_relationship') AS paben_relationship,
  JSONExtractString(if(op = 'd', before_data, after_data), 'paben_sch_reg_no') AS paben_sch_reg_no,
  JSONExtractString(if(op = 'd', before_data, after_data), 'paben_stud_ben') AS paben_stud_ben,
  JSONExtractString(if(op = 'd', before_data, after_data), 'paben_stud_class') AS paben_stud_class,
  JSONExtractString(if(op = 'd', before_data, after_data), 'paben_pin_no') AS paben_pin_no,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'gin_web_pa_beneficiary_sch'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
