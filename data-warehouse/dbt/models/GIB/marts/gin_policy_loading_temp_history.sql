-- source: stg_gin_policy_loading_temp  pk: pol_policy_no
SELECT
  pol_policy_no,
  pol_pro_code,
  pol_cover_from,
  pol_cover_to,
  pol_currency,
  pol_coinsurance,
  pol_coins_leader,
  coins_pct,
  pol_inception_date,
  pol_client_code,
  pol_agent_code,
  pol_policy_status,
  pol_pol_renewable,
  pol_renewal_date,
  pol_insured1,
  pol_title,
  pol_insured2,
  pol_risk_prop_id,
  pol_sub_class_code,
  pol_cover_type,
  pol_sum_insured,
  pol_gross_prem,
  pol_fap,
  pol_fucultative,
  pol_posted_by,
  pol_posted_on,
  pol_branch,
  pol_gender,
  pol_agent_code2,
  pol_address1,
  pol_address2,
  pol_address3,
  pol_id,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY pol_policy_no ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_gin_policy_loading_temp') }}
ORDER BY pol_policy_no, valid_from
