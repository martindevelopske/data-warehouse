-- source: stg_select_options  pk: so_id
SELECT
  so_id,
  so_enabled,
  so_hidden,
  so_selected,
  so_text,
  so_value,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY so_id ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_select_options') }}
ORDER BY so_id, valid_from
