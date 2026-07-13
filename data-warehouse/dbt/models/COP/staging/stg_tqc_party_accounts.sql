-- source: COP.tq_crm.tqc_party_accounts  topic: COP_tq_crm_reference
SELECT DISTINCT
  if(JSONHas(if(op = 'd', before_data, after_data), 'TPA_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'TPA_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'tpa_code')) AS tpa_code,
  if(JSONHas(if(op = 'd', before_data, after_data), 'TPA_WEF'), JSONExtractString(if(op = 'd', before_data, after_data), 'TPA_WEF'), JSONExtractString(if(op = 'd', before_data, after_data), 'tpa_wef')) AS tpa_wef,
  if(JSONHas(if(op = 'd', before_data, after_data), 'TPA_WET'), JSONExtractString(if(op = 'd', before_data, after_data), 'TPA_WET'), JSONExtractString(if(op = 'd', before_data, after_data), 'tpa_wet')) AS tpa_wet,
  if(JSONHas(if(op = 'd', before_data, after_data), 'TPA_PARTY_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'TPA_PARTY_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'tpa_party_code')) AS tpa_party_code,
  if(JSONHas(if(op = 'd', before_data, after_data), 'TPA_ACT_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'TPA_ACT_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'tpa_act_code')) AS tpa_act_code,
  if(JSONHas(if(op = 'd', before_data, after_data), 'TPA_ACCOUNT_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'TPA_ACCOUNT_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'tpa_account_code')) AS tpa_account_code,
  if(JSONHas(if(op = 'd', before_data, after_data), 'TPA_STATUS'), JSONExtractString(if(op = 'd', before_data, after_data), 'TPA_STATUS'), JSONExtractString(if(op = 'd', before_data, after_data), 'tpa_status')) AS tpa_status,
  if(JSONHas(if(op = 'd', before_data, after_data), 'TPA_ENTITY_TYPE'), JSONExtractString(if(op = 'd', before_data, after_data), 'TPA_ENTITY_TYPE'), JSONExtractString(if(op = 'd', before_data, after_data), 'tpa_entity_type')) AS tpa_entity_type,
  if(JSONHas(if(op = 'd', before_data, after_data), 'TPA_CATEGORY'), JSONExtractString(if(op = 'd', before_data, after_data), 'TPA_CATEGORY'), JSONExtractString(if(op = 'd', before_data, after_data), 'tpa_category')) AS tpa_category,
  if(JSONHas(if(op = 'd', before_data, after_data), 'TPA_ORG_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'TPA_ORG_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'tpa_org_code')) AS tpa_org_code,
  if(JSONHas(if(op = 'd', before_data, after_data), 'TPA_MODIFIED_BY'), JSONExtractString(if(op = 'd', before_data, after_data), 'TPA_MODIFIED_BY'), JSONExtractString(if(op = 'd', before_data, after_data), 'tpa_modified_by')) AS tpa_modified_by,
  if(JSONHas(if(op = 'd', before_data, after_data), 'TPA_MODIFIED_DATE'), JSONExtractString(if(op = 'd', before_data, after_data), 'TPA_MODIFIED_DATE'), JSONExtractString(if(op = 'd', before_data, after_data), 'tpa_modified_date')) AS tpa_modified_date,
  if(JSONHas(if(op = 'd', before_data, after_data), 'TPA_CREATED_DATE'), JSONExtractString(if(op = 'd', before_data, after_data), 'TPA_CREATED_DATE'), JSONExtractString(if(op = 'd', before_data, after_data), 'tpa_created_date')) AS tpa_created_date,
  if(JSONHas(if(op = 'd', before_data, after_data), 'TPA_CREATED_BY'), JSONExtractString(if(op = 'd', before_data, after_data), 'TPA_CREATED_BY'), JSONExtractString(if(op = 'd', before_data, after_data), 'tpa_created_by')) AS tpa_created_by,
  if(JSONHas(if(op = 'd', before_data, after_data), 'TPA_ACCOUNT_SYSTEM'), JSONExtractString(if(op = 'd', before_data, after_data), 'TPA_ACCOUNT_SYSTEM'), JSONExtractString(if(op = 'd', before_data, after_data), 'tpa_account_system')) AS tpa_account_system,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.COP_tq_crm_reference
WHERE lower(source_table) = 'tqc_party_accounts'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
