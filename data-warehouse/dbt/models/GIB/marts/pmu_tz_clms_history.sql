-- source: stg_pmu_tz_clms  pk: country
SELECT
  country,
  pdt,
  claimnumber,
  policy,
  clientac,
  agency,
  year,
  lossdte,
  grsamt,
  facex,
  qst,
  fsplus,
  snsplus,
  thdsplus,
  facri,
  own,
  totpdtd,
  advdate,
  lossdesc,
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
FROM {{ ref('stg_pmu_tz_clms') }}
ORDER BY country, valid_from
