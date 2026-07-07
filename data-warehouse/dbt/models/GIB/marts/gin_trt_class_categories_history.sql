-- source: stg_gin_trt_class_categories  pk: tcc_code
SELECT
  tcc_code,
  tcc_ta_code,
  tcc_ta_shr_desc,
  tcc_as_code,
  tcc_rc_code,
  tcc_rc_sht_desc,
  tcc_scl_code,
  tcc_retention_limit,
  tcc_retention_type,
  tcc_min_eml,
  tcc_fac_oblig_limit,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY tcc_code ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_gin_trt_class_categories') }}
ORDER BY tcc_code, valid_from
