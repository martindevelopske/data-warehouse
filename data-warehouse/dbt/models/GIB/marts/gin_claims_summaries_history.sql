-- source: stg_gin_claims_summaries  pk: cms_scl_code
SELECT
  cms_scl_code,
  cms_pro_code,
  cms_uwyr,
  cms_month,
  cms_ost_bf,
  cms_new_reserve,
  cms_revisions,
  cms_claim_paid,
  cms_fee_paid,
  cms_recovery,
  cms_salvage,
  cms_ost_cf,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY cms_scl_code ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_gin_claims_summaries') }}
ORDER BY cms_scl_code, valid_from
