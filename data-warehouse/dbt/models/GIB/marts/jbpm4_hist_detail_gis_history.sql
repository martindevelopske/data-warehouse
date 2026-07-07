-- source: stg_jbpm4_hist_detail_gis  pk: dbid_
SELECT
  dbid_,
  class_,
  dbversion_,
  userid_,
  time_,
  hproci_,
  hprociidx_,
  hacti_,
  hactiidx_,
  htask_,
  htaskidx_,
  hvar_,
  hvaridx_,
  message_,
  old_int_,
  new_int_,
  old_str_,
  new_str_,
  old_time_,
  new_time_,
  parent_,
  parent_idx_,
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
FROM {{ ref('stg_jbpm4_hist_detail_gis') }}
ORDER BY dbid_, valid_from
