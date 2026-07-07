-- source: stg_gin_claim_seq  pk: cseq_cmb_prefix
SELECT
  cseq_cmb_prefix,
  cseq_brn_code,
  cseq_uwyr,
  cseq_clm_seq,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY cseq_cmb_prefix ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_gin_claim_seq') }}
ORDER BY cseq_cmb_prefix, valid_from
