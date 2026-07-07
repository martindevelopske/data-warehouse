-- source: stg_gin_doc_dummy_sub_sections  pk: dssec_code
SELECT
  dssec_code,
  dssec_dsec_code,
  dssec_pol_batch_no,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY dssec_code ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_gin_doc_dummy_sub_sections') }}
ORDER BY dssec_code, valid_from
