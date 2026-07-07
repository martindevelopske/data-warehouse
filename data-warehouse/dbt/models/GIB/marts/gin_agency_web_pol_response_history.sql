-- source: stg_gin_agency_web_pol_response  pk: awpr_code
SELECT
  awpr_code,
  awpr_awp_pol_batch_no,
  awpr_response_desc,
  awpr_response_msg,
  awpr_response_errmsg,
  awpr_response_code,
  awpr_response_status,
  awpr_created_date,
  awpr_request_desc,
  awpr_request_msg,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY awpr_code ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_gin_agency_web_pol_response') }}
ORDER BY awpr_code, valid_from
