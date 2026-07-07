-- source: stg_gin_agency_web_log_responses  pk: awl_code
SELECT
  awl_code,
  awl_response_desc,
  awl_response_status,
  awl_trans_date,
  awl_created_date,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY awl_code ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_gin_agency_web_log_responses') }}
ORDER BY awl_code, valid_from
