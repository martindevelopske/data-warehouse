-- source: stg_tqc_sys_prcss_subarea_lmts  pk: spsat_code
SELECT
  spsat_code,
  spsat_sprsa_code,
  spsat_no_of_level,
  spsat_min_limit,
  spsat_max_limit,
  spsat_pro_code,
  spsat_pro_sht_desc,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY spsat_code ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_tqc_sys_prcss_subarea_lmts') }}
ORDER BY spsat_code, valid_from
