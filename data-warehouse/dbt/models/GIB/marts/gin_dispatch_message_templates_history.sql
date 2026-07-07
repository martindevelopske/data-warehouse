-- source: stg_gin_dispatch_message_templates  pk: dmt_code
SELECT
  dmt_code,
  dmt_msgt_code,
  dmt_dd_code,
  dmt_client_type,
  dmt_trans_type,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY dmt_code ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_gin_dispatch_message_templates') }}
ORDER BY dmt_code, valid_from
