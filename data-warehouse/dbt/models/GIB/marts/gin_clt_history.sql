-- source: stg_gin_clt  pk: clt_ta_code
SELECT
  clt_ta_code,
  clt_ta_sht_desc,
  clt_scl_code,
  clt_wef,
  clt_wet,
  clt_code,
  clt_as_code,
  clt_retention_limit,
  clt_min_eml,
  clt_new_scl,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY clt_ta_code ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_gin_clt') }}
ORDER BY clt_ta_code, valid_from
