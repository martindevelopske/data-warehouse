-- source: stg_gin_arrangement_setups  pk: as_code
SELECT
  as_code,
  as_retention_limit,
  as_uwyr,
  as_ta_code,
  as_status,
  as_statua_by,
  as_status_date,
  as_done_by,
  as_date_done,
  as_fac_oblig_limit,
  as_agn_code,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY as_code ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_gin_arrangement_setups') }}
ORDER BY as_code, valid_from
