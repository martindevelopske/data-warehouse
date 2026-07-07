-- source: stg_aki_hospital_dtls_tb  pk: facility_name
SELECT
  facility_name,
  spr_postal_address,
  spr_physical_address,
  spr_phone,
  twn_name,
  contact_name,
  claimant_ref_no,
  appoint_date,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY facility_name ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_aki_hospital_dtls_tb') }}
ORDER BY facility_name, valid_from
