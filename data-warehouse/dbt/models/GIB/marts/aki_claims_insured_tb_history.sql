-- source: stg_aki_claims_insured_tb  pk: insured
SELECT
  insured,
  postal_addrs,
  physical_addrs,
  telephone,
  mobile_no,
  clnt_email_addrs,
  cnt_pin,
  id_no,
  occupation,
  cmb_claim_no,
  policy_number,
  motorvehiclecode,
  property_id,
  chasis_no,
  engine_no,
  causation_desc,
  loss_date_time,
  location,
  event,
  event_date,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY insured ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_aki_claims_insured_tb') }}
ORDER BY insured, valid_from
