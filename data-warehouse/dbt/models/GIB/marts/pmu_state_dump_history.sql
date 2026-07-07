-- source: stg_pmu_state_dump  pk: country
SELECT
  country,
  ty,
  account,
  trndate,
  tob,
  trnno,
  policy_claim,
  client,
  grsamt,
  sd,
  tl,
  extras,
  bcom,
  wht,
  settled,
  netdue,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY country ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_pmu_state_dump') }}
ORDER BY country, valid_from
