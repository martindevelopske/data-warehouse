-- source: stg_gin_cover_sequences  pk: cv_seq_code
SELECT
  cv_seq_code,
  cv_seq_pro_code,
  cv_seq_next_no,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY cv_seq_code ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_gin_cover_sequences') }}
ORDER BY cv_seq_code, valid_from
