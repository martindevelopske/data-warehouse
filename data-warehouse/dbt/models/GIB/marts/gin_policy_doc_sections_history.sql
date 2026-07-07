-- source: stg_gin_policy_doc_sections  pk: pdsec_dsec_code
SELECT
  pdsec_dsec_code,
  pdsec_dhd_code,
  pdsec_pol_batch_no,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY pdsec_dsec_code ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_gin_policy_doc_sections') }}
ORDER BY pdsec_dsec_code, valid_from
