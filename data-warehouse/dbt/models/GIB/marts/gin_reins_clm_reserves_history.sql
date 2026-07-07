-- source: stg_gin_reins_clm_reserves  pk: rcr_code
SELECT
  rcr_code,
  rcr_trt_code,
  rcr_trt_sht_desc,
  rcr_amt,
  rcr_reserve_dt,
  rcr_cmb_claim_no,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY rcr_code ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_gin_reins_clm_reserves') }}
ORDER BY rcr_code, valid_from
