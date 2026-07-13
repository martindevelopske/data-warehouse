-- source: stg_tqc_agency_loading_temp  pk: agn_account_code
SELECT
  agn_account_code,
  agn_account_type,
  agn_account_name,
  agn_address1,
  agn_address2,
  agn_city_town_code,
  agn_gender,
  agn_contact_person,
  agn_phone_number,
  agn_fax_number,
  agn_email_address,
  agn_joining_date,
  agn_posted_on,
  agn_branch,
  agn_old_branch,
  agn_nl_code,
  agn_id,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY agn_account_code ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_tqc_agency_loading_temp') }}
ORDER BY agn_account_code, valid_from
