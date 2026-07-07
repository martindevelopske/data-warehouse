-- source: stg_gin_pol_med_cat_dep_type_dets  pk: pmcdtd_code
SELECT
  pmcdtd_code,
  pmcdtd_pmcfd_code,
  pmcdtd_dep_code,
  pmcdtd_males,
  pmcdtd_females,
  pmcdtd_total,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY pmcdtd_code ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_gin_pol_med_cat_dep_type_dets') }}
ORDER BY pmcdtd_code, valid_from
