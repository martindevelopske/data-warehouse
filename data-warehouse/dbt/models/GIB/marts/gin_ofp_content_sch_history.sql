-- source: stg_gin_ofp_content_sch  pk: ocs_code
SELECT
  ocs_code,
  ocs_ipu_code,
  ocs_si_amt,
  ocs_execess,
  ocs_basic_val,
  ocs_qr_code,
  ocs_qsr_code,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY ocs_code ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_gin_ofp_content_sch') }}
ORDER BY ocs_code, valid_from
