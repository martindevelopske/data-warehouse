-- source: stg_gin_dppa_sch  pk: dppas_code
SELECT
  dppas_code,
  dppas_ipu_code,
  dppas_death_amt,
  dppas_pd_amt,
  dppas_ttd_amt,
  dppas_me_amt,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY dppas_code ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_gin_dppa_sch') }}
ORDER BY dppas_code, valid_from
