-- source: stg_tqc_client_systems  pk: csys_code
SELECT
  csys_code,
  csys_clnt_code,
  csys_sys_code,
  csys_wef,
  csys_wet,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY csys_code ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_tqc_client_systems') }}
ORDER BY csys_code, valid_from
