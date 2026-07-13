-- source: stg_hte_gin_completion_remarks  pk: rn_
SELECT
  rn_,
  crm_code,
  crm_organization_code,
  crm_applicable_area,
  crm_remark,
  crm_remark_type,
  crm_title,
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
FROM {{ ref('stg_cop_hte_gin_completion_remarks') }}
ORDER BY rn_, valid_from
