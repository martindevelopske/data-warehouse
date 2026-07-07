-- source: stg_gin_dispatch_attachments  pk: da_code
SELECT
  da_code,
  da_alert_code,
  da_sht_desc,
  da_desc,
  da_dispatch_doc_code,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY da_code ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_gin_dispatch_attachments') }}
ORDER BY da_code, valid_from
