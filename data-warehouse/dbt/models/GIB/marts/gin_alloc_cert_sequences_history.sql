-- source: stg_gin_alloc_cert_sequences  pk: acseq_code
SELECT
  acseq_code,
  acseq_seq_code,
  acseq_agn_code,
  acseq_brn_code,
  acseq_from_no,
  acseq_to_no,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY acseq_code ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_gin_alloc_cert_sequences') }}
ORDER BY acseq_code, valid_from
