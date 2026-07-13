-- source: stg_hte_tqc_branch_contacts  pk: rn_
SELECT
  rn_,
  tbc_brn_code,
  tbc_code,
  tbc_designation,
  tbc_email_address,
  tbc_id_number,
  tbc_mobile_number,
  tbc_name,
  tbc_physical_address,
  tbc_telephone,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY rn_ ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_hte_tqc_branch_contacts') }}
ORDER BY rn_, valid_from
