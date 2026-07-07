-- source: stg_hte_gin_email_reports  pk: rn_
SELECT
  rn_,
  emrpt_code,
  emrpt_organization_code,
  emrpt_rpt_code,
  emrpt_version,
  emrpt_desc,
  emrpt_level,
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
FROM {{ ref('stg_hte_gin_email_reports') }}
ORDER BY rn_, valid_from
