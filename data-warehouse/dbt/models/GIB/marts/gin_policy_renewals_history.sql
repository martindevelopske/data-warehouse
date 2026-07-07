-- source: stg_gin_policy_renewals  pk: pren_code
SELECT
  pren_code,
  pren_pol_batch_no,
  pren_pol_policy_no,
  pren_make_up,
  pren_agnt_code,
  pren_prp_code,
  pren_pro_code,
  pren_renewal_date,
  pren_fap_premium,
  pren_uw_status,
  pren_notice_no,
  pren_notice_status,
  pren_trans_date,
  pren_prepare_by,
  pren_agnt_sht_desc,
  pren_sum_insured,
  pren_uw_yr,
  pren_notice_updt_by,
  pren_notice_updt,
  pren_status,
  pren_print_status,
  pren_made_up,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY pren_code ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_gin_policy_renewals') }}
ORDER BY pren_code, valid_from
