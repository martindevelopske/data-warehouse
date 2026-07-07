-- source: stg_gin_quotation_agencies  pk: qua_code
SELECT
  qua_code,
  qua_quot_code,
  qua_agn_code,
  qua_agn_asgn,
  qua_authorized,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY qua_code ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_gin_quotation_agencies') }}
ORDER BY qua_code, valid_from
