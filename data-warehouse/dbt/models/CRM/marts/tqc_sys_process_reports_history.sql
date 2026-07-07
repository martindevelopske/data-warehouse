-- source: stg_tqc_sys_process_reports  pk: sprr_code
SELECT
  sprr_code,
  sprr_rpt_code,
  sprr_sprc_code,
  sprr_desc,
  sprr_type,
  sprr_sdt_code,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY sprr_code ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_tqc_sys_process_reports') }}
ORDER BY sprr_code, valid_from
