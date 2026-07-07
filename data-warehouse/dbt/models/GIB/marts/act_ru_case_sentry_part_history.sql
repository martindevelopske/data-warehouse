-- source: stg_act_ru_case_sentry_part  pk: id_
SELECT
  id_,
  rev_,
  case_inst_id_,
  case_exec_id_,
  sentry_id_,
  type_,
  source_case_exec_id_,
  standard_event_,
  source_,
  variable_event_,
  variable_name_,
  satisfied_,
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
FROM {{ ref('stg_act_ru_case_sentry_part') }}
ORDER BY id_, valid_from
