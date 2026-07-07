-- source: stg_tqc_client_grp  pk: clntg_code
SELECT
  clntg_code,
  clng_name,
  clnt_min,
  clnt_max,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY clntg_code ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_tqc_client_grp') }}
ORDER BY clntg_code, valid_from
