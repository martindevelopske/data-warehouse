-- source: stg_tqc_faq_topics  pk: topic_code
SELECT
  topic_code,
  topic_title,
  topic_pro_code,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY topic_code ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_tqc_faq_topics') }}
ORDER BY topic_code, valid_from
