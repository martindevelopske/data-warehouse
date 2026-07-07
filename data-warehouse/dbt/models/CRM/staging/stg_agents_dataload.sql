-- source: CRM.tq_crm.agents_dataload  topic: CRM_tq_crm_reference
SELECT DISTINCT
  JSONExtractString(if(op = 'd', before_data, after_data), 'agent_code') AS agent_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'agent_unit_code') AS agent_unit_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'agent_agency_code') AS agent_agency_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'unit_manager') AS unit_manager,
  JSONExtractString(if(op = 'd', before_data, after_data), 'agency_manager') AS agency_manager,
  JSONExtractString(if(op = 'd', before_data, after_data), 'branch_manager') AS branch_manager,
  JSONExtractString(if(op = 'd', before_data, after_data), 'regional_manager') AS regional_manager,
  JSONExtractString(if(op = 'd', before_data, after_data), 'joining_date') AS joining_date,
  JSONExtractString(if(op = 'd', before_data, after_data), 'agent_name') AS agent_name,
  JSONExtractString(if(op = 'd', before_data, after_data), 'contact_person') AS contact_person,
  JSONExtractString(if(op = 'd', before_data, after_data), 'physical_address') AS physical_address,
  JSONExtractString(if(op = 'd', before_data, after_data), 'postal_address') AS postal_address,
  JSONExtractString(if(op = 'd', before_data, after_data), 'tel_no')   AS tel_no,
  JSONExtractString(if(op = 'd', before_data, after_data), 'fax')      AS fax,
  JSONExtractString(if(op = 'd', before_data, after_data), 'gender')   AS gender,
  JSONExtractString(if(op = 'd', before_data, after_data), 'licence_status') AS licence_status,
  JSONExtractString(if(op = 'd', before_data, after_data), 'terminated') AS terminated,
  JSONExtractString(if(op = 'd', before_data, after_data), 'terminated_date') AS terminated_date,
  JSONExtractString(if(op = 'd', before_data, after_data), 'comm_adv_bal') AS comm_adv_bal,
  JSONExtractString(if(op = 'd', before_data, after_data), 'agent_status') AS agent_status,
  JSONExtractString(if(op = 'd', before_data, after_data), 'pin_no')   AS pin_no,
  JSONExtractString(if(op = 'd', before_data, after_data), 'email')    AS email,
  JSONExtractString(if(op = 'd', before_data, after_data), 'town')     AS town,
  JSONExtractString(if(op = 'd', before_data, after_data), 'country')  AS country,
  JSONExtractString(if(op = 'd', before_data, after_data), 'id_no')    AS id_no,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'account_type') AS account_type,
  JSONExtractString(if(op = 'd', before_data, after_data), 'postal_code') AS postal_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'balance')   AS balance,
  JSONExtractString(if(op = 'd', before_data, after_data), 'branch_code') AS branch_code,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.CRM_tq_crm_reference
WHERE source_table = 'agents_dataload'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
