-- source: stg_aki_service_provider_tb  pk: spt_name
SELECT
  spt_name,
  provider_name,
  spr_postal_address,
  spr_physical_address,
  spr_phone,
  pin,
  appoint_date,
  estimate_fee,
  twn_name,
  completion_remarks,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY spt_name ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_aki_service_provider_tb') }}
ORDER BY spt_name, valid_from
