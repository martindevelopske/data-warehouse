-- source: stg_tqc_company_memo_cc  pk: cc_code
SELECT
  cc_code,
  cc_comem_code,
  cc_name,
  cc_address,
  cc_remarks,
  cc_type,
  cc_codetown,
  cc_email_addr,
  cc_addressee_code,
  cc_addressee_type,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY cc_code ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_tqc_company_memo_cc') }}
ORDER BY cc_code, valid_from
