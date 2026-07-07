-- source: stg_tqc_dd_failed_remarks  pk: dfr_code
SELECT
  dfr_code,
  dfr_failed_remark,
  dfr_appl_level,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY dfr_code ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_tqc_dd_failed_remarks') }}
ORDER BY dfr_code, valid_from
