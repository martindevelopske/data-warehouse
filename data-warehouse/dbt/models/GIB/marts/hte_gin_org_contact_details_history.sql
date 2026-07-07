-- source: stg_hte_gin_org_contact_details  pk: rn_
SELECT
  rn_,
  orcd_code,
  orcd_organization_code,
  orcd_orgc_code,
  orcd_version,
  orcd_default,
  orcd_description,
  orcd_value,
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
FROM {{ ref('stg_hte_gin_org_contact_details') }}
ORDER BY rn_, valid_from
