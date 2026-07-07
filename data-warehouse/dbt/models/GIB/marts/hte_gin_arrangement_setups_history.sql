-- source: stg_hte_gin_arrangement_setups  pk: rn_
SELECT
  rn_,
  as_agn_code,
  as_code,
  as_fac_oblig_limit,
  as_retention_limit,
  as_ta_code,
  as_uwyr,
  as_date_done,
  as_status_date,
  as_done_by,
  as_statua_by,
  as_status,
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
FROM {{ ref('stg_hte_gin_arrangement_setups') }}
ORDER BY rn_, valid_from
