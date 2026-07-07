-- source: stg_gin_agency_exemptions  pk: gae_code
SELECT
  gae_code,
  gae_account_type,
  gae_agn_code,
  gae_agn_sht_desc,
  gae_agn_name,
  gae_cert_exp_notify,
  gae_canc_due_notify,
  gae_auto_canc,
  gae_cc_eternal,
  gae_cc_email,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY gae_code ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_gin_agency_exemptions') }}
ORDER BY gae_code, valid_from
