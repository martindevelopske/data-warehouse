-- source: stg_tqc_branch_contacts  pk: tbc_code
SELECT
  tbc_code,
  tbc_name,
  tbc_designation,
  tbc_mobile_number,
  tbc_telephone,
  tbc_id_number,
  tbc_physical_address,
  tbc_email_address,
  tbc_brn_code,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY tbc_code ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_tqc_branch_contacts') }}
ORDER BY tbc_code, valid_from
