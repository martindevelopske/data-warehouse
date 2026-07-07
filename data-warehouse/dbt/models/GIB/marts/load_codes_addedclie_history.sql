-- source: stg_load_codes_addedclie  pk: clnt_these_clients_h
SELECT
  clnt_these_clients_h,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY clnt_these_clients_h ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_load_codes_addedclie') }}
ORDER BY clnt_these_clients_h, valid_from
