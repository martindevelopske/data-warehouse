-- source: stg_api_web_cert_rec  pk: wcr_code
SELECT
  wcr_code,
  wcr_ipuw_id,
  wcr_polw_id,
  wcr_trans_no,
  wcr_request_number,
  wcr_wef,
  wcr_wet,
  wcr_cert_type,
  wcr_property_id,
  wcr_issue_dt,
  wcr_cer_cert_no,
  wcr_ipu_code,
  wcr_status,
  wcr_status_remarks,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY wcr_code ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_api_web_cert_rec') }}
ORDER BY wcr_code, valid_from
