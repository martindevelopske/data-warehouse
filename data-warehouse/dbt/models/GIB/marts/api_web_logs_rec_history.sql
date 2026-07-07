-- source: stg_api_web_logs_rec  pk: pwl_code
SELECT
  pwl_code,
  pwl_identifier,
  pwl_date,
  pwl_agnt_sht_desc,
  pwl_trans_type,
  pwl_api_ref,
  pwl_api_remarks,
  pwl_process_status,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY pwl_code ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_api_web_logs_rec') }}
ORDER BY pwl_code, valid_from
