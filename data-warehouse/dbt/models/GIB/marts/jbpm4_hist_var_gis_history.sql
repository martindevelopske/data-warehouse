-- source: stg_jbpm4_hist_var_gis  pk: dbid_
SELECT
  dbid_,
  dbversion_,
  procinstid_,
  executionid_,
  varname_,
  value_,
  hproci_,
  htask_,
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
FROM {{ ref('stg_jbpm4_hist_var_gis') }}
ORDER BY dbid_, valid_from
