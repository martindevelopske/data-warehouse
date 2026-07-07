-- source: stg_gin_reins_clm_reserve_hist  pk: rcrh_code
SELECT
  rcrh_code,
  rcrh_trt_code,
  rcrh_trt_sht_desc,
  rcrh_amt,
  rcrh_reserve_dt,
  rcrh_cmb_claim_no,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY rcrh_code ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_gin_reins_clm_reserve_hist') }}
ORDER BY rcrh_code, valid_from
