-- source: stg_gin_doc_dummy_sections  pk: dsec_code
SELECT
  dsec_code,
  dsec_scl_code,
  dsec_pol_batch_no,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY dsec_code ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_gin_doc_dummy_sections') }}
ORDER BY dsec_code, valid_from
