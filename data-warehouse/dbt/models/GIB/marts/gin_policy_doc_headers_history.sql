-- source: stg_gin_policy_doc_headers  pk: pdhd_dhd_code
SELECT
  pdhd_dhd_code,
  pdhd_pol_batch_no,
  pdhd_pro_code,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY pdhd_dhd_code ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_gin_policy_doc_headers') }}
ORDER BY pdhd_dhd_code, valid_from
