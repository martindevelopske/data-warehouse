-- source: stg_tqc_client_titles  pk: clt_code
SELECT
  clt_code,
  clt_sht_desc,
  clnt_desc,
  clt_gender,
  clt_fetched_from_aims,
  clt_org_code,
  clt_modified_date,
  clt_modified_by,
  clt_created_date,
  clt_created_by,
  created_by,
  created_date,
  modified_by,
  modified_date,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY clt_code ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_tqc_client_titles') }}
ORDER BY clt_code, valid_from
