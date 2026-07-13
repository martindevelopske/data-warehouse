-- source: stg_tqc_parties  pk: pa_code
SELECT
  pa_code,
  pa_identity_type,
  pa_identity_number,
  pa_name,
  pa_wef,
  pa_wet,
  pa_category,
  pa_issuer_cou_code,
  pa_residence_cou_code,
  pa_created_date,
  pa_profile_picture,
  pa_gender,
  pa_pin_number,
  pa_date_of_birth,
  pa_org_code,
  pa_account_code,
  pa_org_grp_code,
  pa_created_by,
  pa_modified_by,
  pa_modified_date,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY pa_code ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_tqc_parties') }}
ORDER BY pa_code, valid_from
