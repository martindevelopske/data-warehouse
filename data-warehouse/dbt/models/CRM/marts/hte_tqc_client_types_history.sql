-- source: stg_hte_tqc_client_types  pk: rn_
SELECT
  rn_,
  clnty_code,
  clnty_created_date,
  clnty_modified_date,
  clnty_org_code,
  clnty_category,
  clnty_clnt_type,
  clnty_created_by,
  clnty_desc,
  clnty_modified_by,
  clnty_person,
  clnty_type,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY rn_ ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_hte_tqc_client_types') }}
ORDER BY rn_, valid_from
