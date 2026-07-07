-- source: stg_clms_claimants_perils  pk: cmb_claim_no
SELECT
  cmb_claim_no,
  clmt_code,
  clmp_code,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY cmb_claim_no ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_clms_claimants_perils') }}
ORDER BY cmb_claim_no, valid_from
