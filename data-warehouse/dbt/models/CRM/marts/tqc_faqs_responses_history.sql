-- source: stg_tqc_faqs_responses  pk: faq_response_code
SELECT
  faq_response_code,
  response_faq_code,
  faq_response,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY faq_response_code ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_tqc_faqs_responses') }}
ORDER BY faq_response_code, valid_from
