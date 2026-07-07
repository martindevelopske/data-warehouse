-- source: stg_gin_dms_doc_temp  pk: ddt_code
SELECT
  ddt_code,
  ddt_policy_no,
  ddt_product_name,
  ddt_agent_name,
  ddt_quote_no,
  ddt_client_name,
  ddt_claim_no,
  ddt_doc_id,
  ddt_module,
  ddt_pol_ren_endorse_no,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY ddt_code ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_gin_dms_doc_temp') }}
ORDER BY ddt_code, valid_from
