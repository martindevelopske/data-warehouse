-- source: stg_jbpm4_execution_gis  pk: dbid_
SELECT
  dbid_,
  class_,
  dbversion_,
  activityname_,
  procdefid_,
  hasvars_,
  name_,
  key_,
  id_,
  state_,
  susphiststate_,
  priority_,
  hisactinst_,
  parent_,
  instance_,
  superexec_,
  subprocinst_,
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
FROM {{ ref('stg_jbpm4_execution_gis') }}
ORDER BY dbid_, valid_from
