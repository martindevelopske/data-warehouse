-- source: stg_gin_unearned_premium_drp  pk: up_code
SELECT
  up_code,
  up_pol_batch_no,
  up_pol_policy_no,
  up_pro_code,
  up_brn_code,
  up_agn_code,
  up_month,
  up_year,
  up_earned_mnths_days,
  up_unearned_mnths_days,
  up_unearned_prem,
  up_posted_by,
  up_posted_date,
  up_posted,
  up_post_batch_no,
  up_date,
  up_post_amnt,
  up_unearned_facrein,
  up_unearned_coin,
  up_unearned_normal,
  up_unearned_treaty_amt,
  up_unearned_facout_amt,
  up_policy_cover_from,
  up_policy_cover_to,
  up_days_moths,
  up_endorse_diff_amt,
  up_ipu_code,
  up_property_id,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY up_code ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_gin_unearned_premium_drp') }}
ORDER BY up_code, valid_from
