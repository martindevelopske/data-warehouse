-- source: stg_tqc_sms_responses  pk: smsr_code
SELECT
  smsr_code,
  smsr_sms_sent_response,
  smsr_response_meaning,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY smsr_code ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_tqc_sms_responses') }}
ORDER BY smsr_code, valid_from
