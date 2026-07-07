-- source: stg_hte_gin_perils  pk: rn_
SELECT
  rn_,
  per_code,
  per_liability_type,
  per_organization_code,
  per_payment_type,
  per_peril_type,
  per_wef,
  per_wet,
  per_desc,
  per_full_desc,
  per_sht_desc,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY rn_ ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_hte_gin_perils') }}
ORDER BY rn_, valid_from
