-- source: stg_jbpm4_variable_gis  pk: dbid_
SELECT
  dbid_,
  class_,
  dbversion_,
  key_,
  converter_,
  hist_,
  execution_,
  task_,
  lob_,
  date_value_,
  double_value_,
  classname_,
  long_value_,
  string_value_,
  text_value_,
  exesys_,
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
FROM {{ ref('stg_jbpm4_variable_gis') }}
ORDER BY dbid_, valid_from
