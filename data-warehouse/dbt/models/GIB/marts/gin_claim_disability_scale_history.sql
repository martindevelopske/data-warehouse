-- source: stg_gin_claim_disability_scale  pk: clds_code
SELECT
  clds_code,
  clds_cmb_claim_no,
  clds_pds_code,
  clds_clmt_code,
  clds_pct,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY clds_code ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_gin_claim_disability_scale') }}
ORDER BY clds_code, valid_from
