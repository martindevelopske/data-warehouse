-- source: stg_tex_claims_claimants  pk: claim_clm_code
SELECT
  claim_clm_code,
  claimants_cld_code,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY claim_clm_code ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_tex_claims_claimants') }}
ORDER BY claim_clm_code, valid_from
