-- source: stg_gin_treaties  pk: trs_code
SELECT
  trs_code,
  trs_sht_desc,
  trs_trt_code,
  trs_trt_sht_desc,
  trs_name,
  trs_trtg_code,
  trs_trtg_sht_desc,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY trs_code ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_gin_treaties') }}
ORDER BY trs_code, valid_from
