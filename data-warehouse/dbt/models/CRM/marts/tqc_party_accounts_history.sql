-- source: stg_tqc_party_accounts  pk: tpa_code
SELECT
  tpa_code,
  tpa_wef,
  tpa_wet,
  tpa_party_code,
  tpa_act_code,
  tpa_account_code,
  tpa_status,
  tpa_entity_type,
  tpa_category,
  tpa_org_code,
  tpa_modified_by,
  tpa_modified_date,
  tpa_created_date,
  tpa_created_by,
  tpa_account_system,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY tpa_code ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_tqc_party_accounts') }}
ORDER BY tpa_code, valid_from
