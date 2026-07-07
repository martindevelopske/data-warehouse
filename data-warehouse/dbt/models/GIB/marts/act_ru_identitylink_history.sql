-- source: stg_act_ru_identitylink  pk: id_
SELECT
  id_,
  rev_,
  group_id_,
  type_,
  user_id_,
  task_id_,
  proc_def_id_,
  tenant_id_,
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
FROM {{ ref('stg_act_ru_identitylink') }}
ORDER BY id_, valid_from
