-- source: stg_gin_xol_premiums_reinstated  pk: xpr_code
SELECT
  xpr_code,
  xpr_xols_code,
  xpr_claim_no,
  xpr_xol_reinstated,
  xpr_xp_code,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY xpr_code ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_gin_xol_premiums_reinstated') }}
ORDER BY xpr_code, valid_from
