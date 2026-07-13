-- source: COP.tq_crm.tqc_bancassurance_branches  topic: COP_tq_crm_reference
SELECT DISTINCT
  if(JSONHas(if(op = 'd', before_data, after_data), 'BBB_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'BBB_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'bbb_code')) AS bbb_code,
  if(JSONHas(if(op = 'd', before_data, after_data), 'BBB_BBR_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'BBB_BBR_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'bbb_bbr_code')) AS bbb_bbr_code,
  if(JSONHas(if(op = 'd', before_data, after_data), 'BBB_BRANCH_NAME'), JSONExtractString(if(op = 'd', before_data, after_data), 'BBB_BRANCH_NAME'), JSONExtractString(if(op = 'd', before_data, after_data), 'bbb_branch_name')) AS bbb_branch_name,
  if(JSONHas(if(op = 'd', before_data, after_data), 'BBB_REMARKS'), JSONExtractString(if(op = 'd', before_data, after_data), 'BBB_REMARKS'), JSONExtractString(if(op = 'd', before_data, after_data), 'bbb_remarks')) AS bbb_remarks,
  if(JSONHas(if(op = 'd', before_data, after_data), 'BBB_SHT_DESC'), JSONExtractString(if(op = 'd', before_data, after_data), 'BBB_SHT_DESC'), JSONExtractString(if(op = 'd', before_data, after_data), 'bbb_sht_desc')) AS bbb_sht_desc,
  if(JSONHas(if(op = 'd', before_data, after_data), 'BBB_DATE_CREATED'), JSONExtractString(if(op = 'd', before_data, after_data), 'BBB_DATE_CREATED'), JSONExtractString(if(op = 'd', before_data, after_data), 'bbb_date_created')) AS bbb_date_created,
  if(JSONHas(if(op = 'd', before_data, after_data), 'BBB_CREATED_BY'), JSONExtractString(if(op = 'd', before_data, after_data), 'BBB_CREATED_BY'), JSONExtractString(if(op = 'd', before_data, after_data), 'bbb_created_by')) AS bbb_created_by,
  if(JSONHas(if(op = 'd', before_data, after_data), 'BBB_PHYSICAL_ADDRS'), JSONExtractString(if(op = 'd', before_data, after_data), 'BBB_PHYSICAL_ADDRS'), JSONExtractString(if(op = 'd', before_data, after_data), 'bbb_physical_addrs')) AS bbb_physical_addrs,
  if(JSONHas(if(op = 'd', before_data, after_data), 'BBB_POSTAL_ADDRS'), JSONExtractString(if(op = 'd', before_data, after_data), 'BBB_POSTAL_ADDRS'), JSONExtractString(if(op = 'd', before_data, after_data), 'bbb_postal_addrs')) AS bbb_postal_addrs,
  if(JSONHas(if(op = 'd', before_data, after_data), 'BBB_KBA_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'BBB_KBA_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'bbb_kba_code')) AS bbb_kba_code,
  if(JSONHas(if(op = 'd', before_data, after_data), 'BBB_BNKT_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'BBB_BNKT_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'bbb_bnkt_code')) AS bbb_bnkt_code,
  if(JSONHas(if(op = 'd', before_data, after_data), 'BBB_BNKT_SHT_DESC'), JSONExtractString(if(op = 'd', before_data, after_data), 'BBB_BNKT_SHT_DESC'), JSONExtractString(if(op = 'd', before_data, after_data), 'bbb_bnkt_sht_desc')) AS bbb_bnkt_sht_desc,
  if(JSONHas(if(op = 'd', before_data, after_data), 'BBB_EMAIL'), JSONExtractString(if(op = 'd', before_data, after_data), 'BBB_EMAIL'), JSONExtractString(if(op = 'd', before_data, after_data), 'bbb_email')) AS bbb_email,
  if(JSONHas(if(op = 'd', before_data, after_data), 'BBB_PERSON_NAME'), JSONExtractString(if(op = 'd', before_data, after_data), 'BBB_PERSON_NAME'), JSONExtractString(if(op = 'd', before_data, after_data), 'bbb_person_name')) AS bbb_person_name,
  if(JSONHas(if(op = 'd', before_data, after_data), 'BBB_PERSON_EMAIL'), JSONExtractString(if(op = 'd', before_data, after_data), 'BBB_PERSON_EMAIL'), JSONExtractString(if(op = 'd', before_data, after_data), 'bbb_person_email')) AS bbb_person_email,
  if(JSONHas(if(op = 'd', before_data, after_data), 'BBB_PERSON_COU_CODE'), JSONExtractString(if(op = 'd', before_data, after_data), 'BBB_PERSON_COU_CODE'), JSONExtractString(if(op = 'd', before_data, after_data), 'bbb_person_cou_code')) AS bbb_person_cou_code,
  if(JSONHas(if(op = 'd', before_data, after_data), 'BBB_PERSON_PHONE'), JSONExtractString(if(op = 'd', before_data, after_data), 'BBB_PERSON_PHONE'), JSONExtractString(if(op = 'd', before_data, after_data), 'bbb_person_phone')) AS bbb_person_phone,
  if(JSONHas(if(op = 'd', before_data, after_data), 'BBB_TER_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'BBB_TER_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'bbb_ter_code')) AS bbb_ter_code,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.COP_tq_crm_reference
WHERE lower(source_table) = 'tqc_bancassurance_branches'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
