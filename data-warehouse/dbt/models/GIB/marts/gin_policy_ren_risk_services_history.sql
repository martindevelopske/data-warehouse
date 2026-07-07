-- source: stg_gin_policy_ren_risk_services  pk: prs_code
SELECT
  prs_code,
  prs_ipu_code,
  prs_pol_batch_no,
  prs_pol_policy_no,
  prs_pol_endors_no,
  prs_rss_code,
  prs_rs_code,
  prs_status,
  prs_comments,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY prs_code ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_gin_policy_ren_risk_services') }}
ORDER BY prs_code, valid_from
