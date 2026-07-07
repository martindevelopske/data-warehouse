-- source: stg_jbpm4_hist_procinst_gis  pk: dbid_
SELECT
  dbid_,
  dbversion_,
  id_,
  procdefid_,
  key_,
  start_,
  end_,
  duration_,
  state_,
  endactivity_,
  nextidx_,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY dbid_ ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_jbpm4_hist_procinst_gis') }}
ORDER BY dbid_, valid_from
