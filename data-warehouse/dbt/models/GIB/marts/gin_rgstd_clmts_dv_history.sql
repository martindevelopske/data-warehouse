-- source: stg_gin_rgstd_clmts_dv  pk: rgcld_code
SELECT
  rgcld_code,
  rgcld_div_no,
  rgcld_div_status,
  rcld_clmt_code,
  rgcld_dtt_code,
  rgcld_inv_no,
  rgcld_rec_dt,
  rgcld_date,
  rgcld_exgratia,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY rgcld_code ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_gin_rgstd_clmts_dv') }}
ORDER BY rgcld_code, valid_from
