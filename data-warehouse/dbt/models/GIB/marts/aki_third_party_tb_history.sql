-- source: stg_aki_third_party_tb  pk: claimant
SELECT
  claimant,
  cmb_pol_policy_no,
  cld_phone,
  cld_address,
  cld_pin,
  cld_id_no,
  property_id,
  damage_suffered,
  cld_dt_dob,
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
FROM {{ ref('stg_aki_third_party_tb') }}
ORDER BY claimant, valid_from
