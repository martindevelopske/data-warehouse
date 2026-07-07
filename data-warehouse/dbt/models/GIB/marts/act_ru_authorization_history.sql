-- source: stg_act_ru_authorization  pk: id_
SELECT
  id_,
  rev_,
  type_,
  group_id_,
  user_id_,
  resource_type_,
  resource_id_,
  perms_,
  removal_time_,
  root_proc_inst_id_,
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
FROM {{ ref('stg_act_ru_authorization') }}
ORDER BY id_, valid_from
