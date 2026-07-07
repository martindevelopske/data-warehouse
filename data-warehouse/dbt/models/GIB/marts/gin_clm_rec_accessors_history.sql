-- source: stg_gin_clm_rec_accessors  pk: crac_code
SELECT
  crac_code,
  crac_spr_code,
  crac_clmr_code,
  crac_access_amt,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY crac_code ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_gin_clm_rec_accessors') }}
ORDER BY crac_code, valid_from
