-- source: stg_master_rcts_wth_wrng_pol  pk: debitmtranno
SELECT
  debitmtranno,
  rctmtranno,
  drref,
  rctotherref,
  drpolicy,
  rctpolicy,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY debitmtranno ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_master_rcts_wth_wrng_pol') }}
ORDER BY debitmtranno, valid_from
