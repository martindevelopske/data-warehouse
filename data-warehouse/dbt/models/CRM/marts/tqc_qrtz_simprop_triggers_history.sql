-- source: stg_tqc_qrtz_simprop_triggers  pk: sched_name
SELECT
  sched_name,
  trigger_name,
  trigger_group,
  str_prop_1,
  str_prop_2,
  str_prop_3,
  int_prop_1,
  int_prop_2,
  long_prop_1,
  long_prop_2,
  dec_prop_1,
  dec_prop_2,
  bool_prop_1,
  bool_prop_2,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY sched_name ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_tqc_qrtz_simprop_triggers') }}
ORDER BY sched_name, valid_from
