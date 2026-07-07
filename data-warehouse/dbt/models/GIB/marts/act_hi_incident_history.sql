-- source: stg_act_hi_incident  pk: id_
SELECT
  id_,
  proc_def_key_,
  proc_def_id_,
  root_proc_inst_id_,
  proc_inst_id_,
  execution_id_,
  create_time_,
  end_time_,
  incident_msg_,
  incident_type_,
  activity_id_,
  failed_activity_id_,
  cause_incident_id_,
  root_cause_incident_id_,
  configuration_,
  history_configuration_,
  incident_state_,
  tenant_id_,
  job_def_id_,
  annotation_,
  removal_time_,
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
FROM {{ ref('stg_act_hi_incident') }}
ORDER BY id_, valid_from
