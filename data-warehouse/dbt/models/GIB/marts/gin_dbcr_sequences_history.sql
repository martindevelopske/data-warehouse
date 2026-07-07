-- source: stg_gin_dbcr_sequences  pk: dbcr_seq_code
SELECT
  dbcr_seq_code,
  dbcr_seq_type,
  dbcr_seq_no_type,
  dbcr_seq_brn,
  dbcr_seq_uwyr,
  dbcr_seq_next_no,
  dbcr_seq_pro_prefix,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY dbcr_seq_code ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_gin_dbcr_sequences') }}
ORDER BY dbcr_seq_code, valid_from
