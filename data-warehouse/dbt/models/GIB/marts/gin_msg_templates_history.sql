-- source: stg_gin_msg_templates  pk: msgt_code
SELECT
  msgt_code,
  msgt_sht_desc,
  msgt_msg,
  msgt_msg_subject,
  msgt_not_code,
  msgt_not_rec_code,
  msgt_class,
  msgt_pro_code,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY msgt_code ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_gin_msg_templates') }}
ORDER BY msgt_code, valid_from
