-- source: stg_tqc_web_quote_leads  pk: wql_code
SELECT
  wql_code,
  wql_full_names,
  wql_email_address,
  wql_cou_id,
  wql_mobile_number,
  wql_quot_code,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY wql_code ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_tqc_web_quote_leads') }}
ORDER BY wql_code, valid_from
