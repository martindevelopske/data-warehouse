-- source: stg_hte_tqc_client_systems  pk: rn_
SELECT
  rn_,
  csys_clnt_code,
  csys_code,
  csys_created_date,
  csys_modified_date,
  csys_sys_code,
  csys_wef,
  csys_wet,
  csys_created_by,
  csys_modified_by,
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
FROM {{ ref('stg_hte_tqc_client_systems') }}
ORDER BY rn_, valid_from
