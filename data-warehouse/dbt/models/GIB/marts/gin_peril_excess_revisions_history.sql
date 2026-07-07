-- source: stg_gin_peril_excess_revisions  pk: pexr_code
SELECT
  pexr_code,
  pexr_per_pt_code,
  pexr_type,
  pexr_excess_amount,
  pexr_ggt_trans_no,
  pexr_btr_trans_code,
  pexr_perrev_code,
  pexr_clmp_code,
  pexr_claim_excess_amt,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY pexr_code ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_gin_peril_excess_revisions') }}
ORDER BY pexr_code, valid_from
