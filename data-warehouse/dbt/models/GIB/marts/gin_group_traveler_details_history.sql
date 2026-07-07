-- source: stg_gin_group_traveler_details  pk: ggtd_code
SELECT
  ggtd_code,
  ggtd_grp_code,
  ggtd_policy_no,
  ggtd_name,
  ggtd_dob,
  ggtd_passport_no,
  ggtd_beneficiary,
  ggtd_contact,
  ggtd_discount,
  ggtd_pol_code,
  ggtd_groupname,
  ggtd_source_country,
  ggtd_group_type,
  ggtd_comp_id,
  ggtd_status,
  ggtd_quot_no,
  ggtd_email,
  ggtd_beneficiary_contact,
  ggtd_ailment_desc,
  ggtd_client,
  ggtd_old_passport_no,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY ggtd_code ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_gin_group_traveler_details') }}
ORDER BY ggtd_code, valid_from
