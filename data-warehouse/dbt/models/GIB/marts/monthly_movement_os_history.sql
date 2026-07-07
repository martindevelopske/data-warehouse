-- source: stg_monthly_movement_os  pk: cmb_claim_no
SELECT
  cmb_claim_no,
  mode1,
  client,
  agn_name,
  revised,
  clmrev_date_authorised,
  paid,
  cpv_authorised_dt,
  auth_dates,
  auth_year,
  auth_month,
  month,
  cmb_ipu_code,
  cmb_loss_desc,
  cmb_loss_date_time,
  cmb_ipu_id,
  cmb_pol_policy_no,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY cmb_claim_no ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_monthly_movement_os') }}
ORDER BY cmb_claim_no, valid_from
