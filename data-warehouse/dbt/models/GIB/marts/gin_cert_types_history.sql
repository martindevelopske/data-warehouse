-- source: stg_gin_cert_types  pk: ct_code
SELECT
  ct_code,
  ct_sht_desc,
  ct_desc,
  ct_report_name,
  ct_type,
  ct_cert_type,
  ct_reorder_level,
  ct_reorder_timeline,
  ct_status,
  ct_pass_dep,
  ct_max_pass,
  ct_min_pass,
  ct_narration,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY ct_code ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_gin_cert_types') }}
ORDER BY ct_code, valid_from
