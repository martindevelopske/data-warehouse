-- source: stg_tqc_organization_groups  pk: grp_code
SELECT
  grp_code,
  grp_created_by,
  grp_created_date,
  grp_modified_by,
  grp_modified_date,
  grp_license,
  grp_name,
  org_logo4,
  grp_pin_no,
  grp_reg_no,
  grp_sht_desc,
  grp_vat_number,
  grp_cou_code,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY grp_code ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_tqc_organization_groups') }}
ORDER BY grp_code, valid_from
