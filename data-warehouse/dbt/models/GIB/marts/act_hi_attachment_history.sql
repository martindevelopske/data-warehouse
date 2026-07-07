-- source: stg_act_hi_attachment  pk: id_
SELECT
  id_,
  rev_,
  user_id_,
  name_,
  description_,
  type_,
  task_id_,
  root_proc_inst_id_,
  proc_inst_id_,
  url_,
  content_id_,
  tenant_id_,
  create_time_,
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
FROM {{ ref('stg_act_hi_attachment') }}
ORDER BY id_, valid_from
