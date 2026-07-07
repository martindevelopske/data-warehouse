-- source: stg_gin_policy_doc_section_notes  pk: pdsecn_dsecn_code
SELECT
  pdsecn_dsecn_code,
  pdsecn_dssec_code,
  pdsecn_pol_batch_no,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY pdsecn_dsecn_code ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_gin_policy_doc_section_notes') }}
ORDER BY pdsecn_dsecn_code, valid_from
