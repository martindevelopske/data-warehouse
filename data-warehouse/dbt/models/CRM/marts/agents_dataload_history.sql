-- source: stg_agents_dataload  pk: agent_code
SELECT
  agent_code,
  agent_unit_code,
  agent_agency_code,
  unit_manager,
  agency_manager,
  branch_manager,
  regional_manager,
  joining_date,
  agent_name,
  contact_person,
  physical_address,
  postal_address,
  tel_no,
  fax,
  gender,
  licence_status,
  terminated,
  terminated_date,
  comm_adv_bal,
  agent_status,
  pin_no,
  email,
  town,
  country,
  id_no,
  account_type,
  postal_code,
  balance,
  branch_code,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY agent_code ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_agents_dataload') }}
ORDER BY agent_code, valid_from
