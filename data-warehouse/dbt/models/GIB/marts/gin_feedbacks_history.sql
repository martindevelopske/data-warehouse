-- source: stg_gin_feedbacks  pk: fbk_id
SELECT
  fbk_id,
  fbk_qst_code,
  fbk_qst_rating,
  fbk_clnt_code,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY fbk_id ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_gin_feedbacks') }}
ORDER BY fbk_id, valid_from
