-- source: COP.tq_crm.tqc_bank_branches_30012019  topic: COP_tq_crm_reference
SELECT DISTINCT
  if(JSONHas(if(op = 'd', before_data, after_data), 'BBR_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'BBR_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'bbr_code')) AS bbr_code,
  if(JSONHas(if(op = 'd', before_data, after_data), 'BBR_BNK_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'BBR_BNK_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'bbr_bnk_code')) AS bbr_bnk_code,
  if(JSONHas(if(op = 'd', before_data, after_data), 'BBR_BRANCH_NAME'), JSONExtractString(if(op = 'd', before_data, after_data), 'BBR_BRANCH_NAME'), JSONExtractString(if(op = 'd', before_data, after_data), 'bbr_branch_name')) AS bbr_branch_name,
  if(JSONHas(if(op = 'd', before_data, after_data), 'BBR_REMARKS'), JSONExtractString(if(op = 'd', before_data, after_data), 'BBR_REMARKS'), JSONExtractString(if(op = 'd', before_data, after_data), 'bbr_remarks')) AS bbr_remarks,
  if(JSONHas(if(op = 'd', before_data, after_data), 'BBR_SHT_DESC'), JSONExtractString(if(op = 'd', before_data, after_data), 'BBR_SHT_DESC'), JSONExtractString(if(op = 'd', before_data, after_data), 'bbr_sht_desc')) AS bbr_sht_desc,
  if(JSONHas(if(op = 'd', before_data, after_data), 'BBR_REF_CODE'), JSONExtractString(if(op = 'd', before_data, after_data), 'BBR_REF_CODE'), JSONExtractString(if(op = 'd', before_data, after_data), 'bbr_ref_code')) AS bbr_ref_code,
  if(JSONHas(if(op = 'd', before_data, after_data), 'BBR_EFT_SUPPORTED'), JSONExtractString(if(op = 'd', before_data, after_data), 'BBR_EFT_SUPPORTED'), JSONExtractString(if(op = 'd', before_data, after_data), 'bbr_eft_supported')) AS bbr_eft_supported,
  if(JSONHas(if(op = 'd', before_data, after_data), 'BBR_DD_SUPPORTED'), JSONExtractString(if(op = 'd', before_data, after_data), 'BBR_DD_SUPPORTED'), JSONExtractString(if(op = 'd', before_data, after_data), 'bbr_dd_supported')) AS bbr_dd_supported,
  if(JSONHas(if(op = 'd', before_data, after_data), 'BBR_DATE_CREATED'), JSONExtractString(if(op = 'd', before_data, after_data), 'BBR_DATE_CREATED'), JSONExtractString(if(op = 'd', before_data, after_data), 'bbr_date_created')) AS bbr_date_created,
  if(JSONHas(if(op = 'd', before_data, after_data), 'BBR_CREATED_BY'), JSONExtractString(if(op = 'd', before_data, after_data), 'BBR_CREATED_BY'), JSONExtractString(if(op = 'd', before_data, after_data), 'bbr_created_by')) AS bbr_created_by,
  if(JSONHas(if(op = 'd', before_data, after_data), 'BBR_PHYSICAL_ADDRS'), JSONExtractString(if(op = 'd', before_data, after_data), 'BBR_PHYSICAL_ADDRS'), JSONExtractString(if(op = 'd', before_data, after_data), 'bbr_physical_addrs')) AS bbr_physical_addrs,
  if(JSONHas(if(op = 'd', before_data, after_data), 'BBR_POSTAL_ADDRS'), JSONExtractString(if(op = 'd', before_data, after_data), 'BBR_POSTAL_ADDRS'), JSONExtractString(if(op = 'd', before_data, after_data), 'bbr_postal_addrs')) AS bbr_postal_addrs,
  if(JSONHas(if(op = 'd', before_data, after_data), 'BBR_KBA_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'BBR_KBA_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'bbr_kba_code')) AS bbr_kba_code,
  if(JSONHas(if(op = 'd', before_data, after_data), 'BBR_BNKT_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'BBR_BNKT_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'bbr_bnkt_code')) AS bbr_bnkt_code,
  if(JSONHas(if(op = 'd', before_data, after_data), 'BBR_BNKT_SHT_DESC'), JSONExtractString(if(op = 'd', before_data, after_data), 'BBR_BNKT_SHT_DESC'), JSONExtractString(if(op = 'd', before_data, after_data), 'bbr_bnkt_sht_desc')) AS bbr_bnkt_sht_desc,
  if(JSONHas(if(op = 'd', before_data, after_data), 'BBR_EMAIL'), JSONExtractString(if(op = 'd', before_data, after_data), 'BBR_EMAIL'), JSONExtractString(if(op = 'd', before_data, after_data), 'bbr_email')) AS bbr_email,
  if(JSONHas(if(op = 'd', before_data, after_data), 'BBR_PERSON_NAME'), JSONExtractString(if(op = 'd', before_data, after_data), 'BBR_PERSON_NAME'), JSONExtractString(if(op = 'd', before_data, after_data), 'bbr_person_name')) AS bbr_person_name,
  if(JSONHas(if(op = 'd', before_data, after_data), 'BBR_PERSON_EMAIL'), JSONExtractString(if(op = 'd', before_data, after_data), 'BBR_PERSON_EMAIL'), JSONExtractString(if(op = 'd', before_data, after_data), 'bbr_person_email')) AS bbr_person_email,
  if(JSONHas(if(op = 'd', before_data, after_data), 'BBR_PERSON_COU_CODE'), JSONExtractString(if(op = 'd', before_data, after_data), 'BBR_PERSON_COU_CODE'), JSONExtractString(if(op = 'd', before_data, after_data), 'bbr_person_cou_code')) AS bbr_person_cou_code,
  if(JSONHas(if(op = 'd', before_data, after_data), 'BBR_PERSON_PHONE'), JSONExtractString(if(op = 'd', before_data, after_data), 'BBR_PERSON_PHONE'), JSONExtractString(if(op = 'd', before_data, after_data), 'bbr_person_phone')) AS bbr_person_phone,
  if(JSONHas(if(op = 'd', before_data, after_data), 'BBR_TER_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'BBR_TER_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'bbr_ter_code')) AS bbr_ter_code,
  if(JSONHas(if(op = 'd', before_data, after_data), 'BBR_BRN_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'BBR_BRN_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'bbr_brn_code')) AS bbr_brn_code,
  if(JSONHas(if(op = 'd', before_data, after_data), 'BBR_PARENT_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'BBR_PARENT_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'bbr_parent_code')) AS bbr_parent_code,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.COP_tq_crm_reference
WHERE lower(source_table) = 'tqc_bank_branches_30012019'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
