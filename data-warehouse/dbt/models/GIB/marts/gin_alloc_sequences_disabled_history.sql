-- source: stg_gin_alloc_sequences_disabled  pk: dis_seq_code
SELECT
  dis_seq_code,
  dis_seq_aseq_code,
  dis_seq_desc,
  dis_seq_user,
  dis_seq_date,
  dis_seq_from,
  dis_seq_to,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY dis_seq_code ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_gin_alloc_sequences_disabled') }}
ORDER BY dis_seq_code, valid_from
