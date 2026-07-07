-- source: stg_tex_organizations  pk: org_code
SELECT
  org_code,
  org_business_reg_no,
  org_name,
  org_regulator_reg_no,
  org_sht_desc,
  org_tax_no,
  address_add_code,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY org_code ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_tex_organizations') }}
ORDER BY org_code, valid_from
