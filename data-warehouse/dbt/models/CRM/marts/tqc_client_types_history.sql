-- source: stg_tqc_client_types  pk: clnty_code
SELECT
  clnty_code,
  clnty_clnt_type,
  clnty_category,
  clnty_type,
  clnty_person,
  clnty_desc,
  clnty_clnt_default,
  clnty_created_by,
  clnty_created_date,
  clnty_modified_by,
  clnty_modified_date,
  clnty_org_code,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY clnty_code ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_tqc_client_types') }}
ORDER BY clnty_code, valid_from
