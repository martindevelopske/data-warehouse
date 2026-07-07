-- source: stg_gin_policy_doc_sub_sections  pk: pdssec_dssec_code
SELECT
  pdssec_dssec_code,
  pdssec_dsec_code,
  pdssec_pol_batch_no,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY pdssec_dssec_code ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_gin_policy_doc_sub_sections') }}
ORDER BY pdssec_dssec_code, valid_from
