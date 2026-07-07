-- source: stg_aki_invest_assess_tb  pk: contact_name
SELECT
  contact_name,
  internal_yes,
  provider_name,
  claim_verdict,
  spr_postal_addr,
  spr_pin,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY contact_name ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_aki_invest_assess_tb') }}
ORDER BY contact_name, valid_from
