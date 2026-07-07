-- source: stg_gin_agency_exempt_accounts  pk: aea_code
SELECT
  aea_code,
  aea_gae_code,
  aea_agn_code,
  aea_prp_code,
  aea_cert_exp_notify,
  aea_canc_due_notify,
  aea_auto_canc,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY aea_code ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_gin_agency_exempt_accounts') }}
ORDER BY aea_code, valid_from
