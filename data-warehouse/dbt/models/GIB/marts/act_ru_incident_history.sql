-- source: stg_act_ru_incident  pk: id_
SELECT
  id_,
  rev_,
  incident_timestamp_,
  incident_msg_,
  incident_type_,
  execution_id_,
  activity_id_,
  failed_activity_id_,
  proc_inst_id_,
  proc_def_id_,
  cause_incident_id_,
  root_cause_incident_id_,
  configuration_,
  tenant_id_,
  job_def_id_,
  annotation_,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY id_ ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_act_ru_incident') }}
ORDER BY id_, valid_from
