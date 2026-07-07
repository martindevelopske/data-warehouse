-- source: stg_gin_completion_remarks  pk: crm_code
SELECT
  crm_code,
  crm_remark,
  crm_remark_type,
  crm_applicable_area,
  crm_title,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY crm_code ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_gin_completion_remarks') }}
ORDER BY crm_code, valid_from
