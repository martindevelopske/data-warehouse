-- source: stg_hte_gin_treaties  pk: rn_
SELECT
  rn_,
  trs_code,
  trs_trt_code,
  trs_trtg_code,
  trs_name,
  trs_sht_desc,
  trs_trt_sht_desc,
  trs_trtg_sht_desc,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY rn_ ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_hte_gin_treaties') }}
ORDER BY rn_, valid_from
