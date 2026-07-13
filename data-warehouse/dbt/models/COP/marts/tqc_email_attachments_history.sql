-- source: stg_tqc_email_attachments  pk: eatt_code
SELECT
  eatt_code,
  eatt_email_code,
  eatt_path,
  eatt_filename,
  eatt_file,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY eatt_code ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_tqc_email_attachments') }}
ORDER BY eatt_code, valid_from
