-- source: stg_gin_catastrophe_accumulation  pk: catacc_code
SELECT
  catacc_code,
  catacc_cmb_claim_no,
  catacc_cat_code,
  catacc_date,
  catacc_amount,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY catacc_code ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_gin_catastrophe_accumulation') }}
ORDER BY catacc_code, valid_from
