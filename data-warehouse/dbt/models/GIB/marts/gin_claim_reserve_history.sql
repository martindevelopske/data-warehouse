-- source: stg_gin_claim_reserve  pk: clr_code
SELECT
  clr_code,
  clr_sub_class,
  clr_amount,
  clr_date,
  clr_loaded,
  clr_username,
  clr_type,
  clr_remarks,
  clr_uw_yr,
  clr_claim_no,
  clr_prp_code,
  clr_loss_date,
  clr_notification_dt,
  clr_peril_code,
  clr_peril_desc,
  clr_loss_desc,
  clr_cur_symbol,
  clr_cur_rate,
  clr_policy_no,
  clr_old_policy_no,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY clr_code ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_gin_claim_reserve') }}
ORDER BY clr_code, valid_from
