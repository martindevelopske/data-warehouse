-- source: stg_gin_peril_attach_fail  pk: gpaf_claim_no
SELECT
  gpaf_claim_no,
  gpaf_error,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY gpaf_claim_no ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_gin_peril_attach_fail') }}
ORDER BY gpaf_claim_no, valid_from
