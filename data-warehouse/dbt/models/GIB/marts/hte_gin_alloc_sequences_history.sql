-- source: stg_hte_gin_alloc_sequences  pk: rn_
SELECT
  rn_,
  aseq_agn_code,
  aseq_brn_code,
  aseq_code,
  aseq_from_no,
  aseq_seq_code,
  aseq_to_no,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY rn_ ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_hte_gin_alloc_sequences') }}
ORDER BY rn_, valid_from
