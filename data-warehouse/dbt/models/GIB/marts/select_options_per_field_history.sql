-- source: stg_select_options_per_field  pk: sopf_field_id
SELECT
  sopf_field_id,
  sopf_select_option_id,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY sopf_field_id ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_select_options_per_field') }}
ORDER BY sopf_field_id, valid_from
