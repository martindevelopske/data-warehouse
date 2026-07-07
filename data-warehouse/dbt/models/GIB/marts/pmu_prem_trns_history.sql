-- source: stg_pmu_prem_trns  pk: country
SELECT
  country,
  year,
  pd,
  pdt,
  tob,
  trndate,
  trnno,
  policy,
  clientac,
  agency,
  sd,
  yc,
  tl,
  wht,
  bcom,
  grsamt,
  man,
  mcom,
  qst,
  qcom,
  fsplus,
  fscom,
  snsplus,
  sscom,
  thdsplus,
  tscom,
  facri,
  fcom,
  own,
  agt_em,
  agtwas,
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
FROM {{ ref('stg_pmu_prem_trns') }}
ORDER BY country, valid_from
