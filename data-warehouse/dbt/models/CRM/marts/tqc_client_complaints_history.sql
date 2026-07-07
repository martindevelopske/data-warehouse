-- source: stg_tqc_client_complaints  pk: comp_code
SELECT
  comp_code,
  comp_clnt_code,
  comp_subject,
  comp_message,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY comp_code ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_tqc_client_complaints') }}
ORDER BY comp_code, valid_from
