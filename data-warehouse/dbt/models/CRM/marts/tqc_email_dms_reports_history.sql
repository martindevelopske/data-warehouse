-- source: stg_tqc_email_dms_reports  pk: emrpt_code
SELECT
  emrpt_code,
  emrpt_sprr_code,
  emrpt_desc,
  emrpt_type,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY emrpt_code ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_tqc_email_dms_reports') }}
ORDER BY emrpt_code, valid_from
