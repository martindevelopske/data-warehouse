-- source: stg_gin_alloc_sequences  pk: aseq_code
SELECT
  aseq_code,
  aseq_seq_code,
  aseq_agn_code,
  aseq_brn_code,
  aseq_from_no,
  aseq_to_no,
  aseq_seq_by,
  aseq_date,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY aseq_code ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_gin_alloc_sequences') }}
ORDER BY aseq_code, valid_from
