-- source: stg_tqc_t24_details  pk: tdls_code
SELECT
  tdls_code,
  tdls_url,
  tdls_new_details,
  tdls_company_id,
  tdls_username,
  tdls_password,
  tdls_default_search_column,
  tqls_status,
  tdls_soap_data,
  tdls_corp_soap_request,
  tdls_search_column2,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY tdls_code ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_tqc_t24_details') }}
ORDER BY tdls_code, valid_from
