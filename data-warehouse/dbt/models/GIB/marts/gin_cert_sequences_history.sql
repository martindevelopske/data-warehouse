-- source: stg_gin_cert_sequences  pk: cs_seq_code
SELECT
  cs_seq_code,
  cs_seq_type,
  cs_seq_no_type,
  cs_seq_brn,
  cs_seq_uwyr,
  cs_seq_next_no,
  cs_seq_pro_prefix,
  cs_seq_covt_code,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY cs_seq_code ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_gin_cert_sequences') }}
ORDER BY cs_seq_code, valid_from
