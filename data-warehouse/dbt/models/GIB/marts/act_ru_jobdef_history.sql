-- source: stg_act_ru_jobdef  pk: id_
SELECT
  id_,
  rev_,
  proc_def_id_,
  proc_def_key_,
  act_id_,
  job_type_,
  job_configuration_,
  suspension_state_,
  job_priority_,
  tenant_id_,
  deployment_id_,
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
FROM {{ ref('stg_act_ru_jobdef') }}
ORDER BY id_, valid_from
