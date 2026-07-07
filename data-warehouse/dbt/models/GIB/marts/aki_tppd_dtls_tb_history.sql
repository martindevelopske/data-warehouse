-- source: stg_aki_tppd_dtls_tb  pk: claimant
SELECT
  claimant,
  cmb_pol_policy_no,
  motor_vehicle_code,
  vehicle_reg_no,
  chasis_no,
  engine_no,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY claimant ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_aki_tppd_dtls_tb') }}
ORDER BY claimant, valid_from
