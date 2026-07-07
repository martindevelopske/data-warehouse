-- source: stg_hte_tqc_client_titles  pk: rn_
SELECT
  rn_,
  clt_code,
  clt_created_date,
  clt_modified_date,
  clt_org_code,
  clnt_desc,
  clt_created_by,
  clt_gender,
  clt_modified_by,
  clt_sht_desc,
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
FROM {{ ref('stg_hte_tqc_client_titles') }}
ORDER BY rn_, valid_from
