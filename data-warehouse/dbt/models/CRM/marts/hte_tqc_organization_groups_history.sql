-- source: stg_hte_tqc_organization_groups  pk: rn_
SELECT
  rn_,
  grp_code,
  grp_cou_code,
  grp_created_date,
  grp_modified_date,
  grp_created_by,
  grp_license,
  grp_modified_by,
  grp_name,
  grp_pin_no,
  grp_reg_no,
  grp_sht_desc,
  grp_vat_number,
  org_logo4,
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
FROM {{ ref('stg_hte_tqc_organization_groups') }}
ORDER BY rn_, valid_from
