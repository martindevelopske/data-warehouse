-- source: stg_gin_generated_sequences  pk: gseq_code
SELECT
  gseq_code,
  gseq_type,
  gseq_no_type,
  gseq_brn,
  gseq_uwyr,
  gseq_seq_no,
  gseq_pro_prefix,
  gseq_seq_used,
  gseq_pol_policy_no,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY gseq_code ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_gin_generated_sequences') }}
ORDER BY gseq_code, valid_from
