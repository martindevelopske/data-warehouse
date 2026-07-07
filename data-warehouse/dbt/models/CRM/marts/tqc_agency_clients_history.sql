-- source: stg_tqc_agency_clients  pk: agnc_code
SELECT
  agnc_code,
  agnc_agn_code,
  agnc_clnt_code,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY agnc_code ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_tqc_agency_clients') }}
ORDER BY agnc_code, valid_from
