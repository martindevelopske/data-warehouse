-- source: stg_gin_clm_generic  pk: gcl_code
SELECT
  gcl_code,
  gcl_cmb_claim_no,
  gcl_1,
  gcl_2,
  gcl_3,
  gcl_4,
  gcl_5,
  gcl_6,
  gcl_7,
  gcl_8,
  gcl_9,
  gcl_10,
  gcl_11,
  gcl_12,
  gcl_13,
  gcl_14,
  gcl_15,
  gcl_16,
  gcl_17,
  gcl_18,
  gcl_19,
  gcl_20,
  gcl_21,
  gcl_22,
  gcl_23,
  gcl_24,
  gcl_25,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY gcl_code ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_gin_clm_generic') }}
ORDER BY gcl_code, valid_from
