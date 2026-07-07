-- source: stg_ik_claim_process_map  pk: cmp_maintype
SELECT
  cmp_maintype,
  cmp_subtype,
  cmp_process_no,
  cmp_process_desc,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY cmp_maintype ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_ik_claim_process_map') }}
ORDER BY cmp_maintype, valid_from
