-- source: stg_pmu_mapped_clmnos_tonew  pk: cmb_claim_no
SELECT
  cmb_claim_no,
  cmb_old_claim_no,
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
FROM {{ ref('stg_pmu_mapped_clmnos_tonew') }}
ORDER BY cmb_claim_no, valid_from
